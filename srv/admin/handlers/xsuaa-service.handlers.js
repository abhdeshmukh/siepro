const cds = require("@sap/cds");
const logger = cds.log("admin", { label: "admin-srv" });

class XsuaaService {
  constructor() {
    this.xsuaa = null;
  }

  // Method to connect to the XSUAA service
  async connectToXsuaa() {
    if (!this.xsuaa) {
      this.xsuaa = await cds.connect.to("xsuaa-api");
    }
    return this.xsuaa;
  }

  // Fetch the IdPs registered in BTP for authentication
  async getIdPs() {
    // Fetch IdPs from BTP
    const xsuaaResp = await this.xsuaa.get("/sap/rest/identity-providers");
    const idp = xsuaaResp?.find(
      (idp) => idp.name && idp.name.includes("application"),
    );
    return idp;
  }

  /**If user is Active will skip the creation in account in BTP */
  async beforeNewUser(req) {
    const user = await cds
      .tx(req)
      .run(SELECT.one.from("UserInfo", { GID: req.data.GID }));
    if (user && user.IsActive) {
      req.error(400, 'User "' + req.data.GID + '" already exists in IdP "');
    }
  }

  async beforeCreateUser(req) {
    try {
      const userPayload = req.data;
      if (!userPayload.IsActive) {
        return req;
      }
      await this.beforeNewUser(req);
      const btpId = await this.createUserInBTP(userPayload);
      logger.info(`BTP id creeated -${btpId}`);
      req.data.ID = btpId;
      return req;
    } catch (err) {
      req.error(400, err.message);
    }
  }

  async createUserInDB(req) {
    try {
      const payload = req.data;
      await cds.tx(req).run(INSERT(payload).into("UserInfo"));
      req.notify("Data Uploaded Successfully");
    } catch (err) {
      logger.error("Error in CreateUserInDB:", err.message); // Log the error
      req.error(400, `${err.message} - Data not inserted into table`);
    }
  }

  async updateUserInDB(req) {
    try {
      const payload = req.data;
      await cds
        .tx(req)
        .run(UPDATE("UserInfo").set(payload).where({ GID: payload?.GID }));
      req.notify("Data Updated Successfully");
    } catch (err) {
      logger.error("Error in UpdateUserInDB:", err.message); // Log the error
      req.error(400, `${err.message} - update failed`);
    }
  }

  // Create a new user in BTP
  async createUser(user) {
    // Create the user and fetch it's ID in BTP
    const newUser = await this.xsuaa.post("/Users", user);
    await this.assignUserGroups(newUser.id, user);
    return newUser.id;
  }

  // Before deactivate delete user from BTP
  async beforeDeActivateUser(req) {
    try {
      const userGID = req?.params[0]?.GID;
      const user = await this.getUserDetails(userGID, req);
      await this.connectToXsuaa();
      const response = await this.xsuaa.delete("/Users/" + user.ID);
      logger.info(`User deleted successfully-${JSON.stringify(response)}`);
      if (response && response?.id) {
        user.ID = null;
        req.userDetails = user;
        return req;
      }
      req.error(400, "Unable to delete the user");
    } catch (err) {
      logger.error(`Unable to delete the user-${err?.message}`);
      req.error(400, `Unable to delete the user`);
    }
  }

  //Create user in BTP before activate
  async beforeActivateUser(req) {
    try {
      const userGID = req?.params[0]?.GID;
      const user = await this.getUserDetails(userGID, req);
      if (user.ID && user.IsActive) {
        req.error("Users already active");
      }
      const btpId = await this.createUserInBTP(user);
      user.ID = btpId;
      req.data = user;
      return req;
    } catch (error) {
      logger.error(`Unable to activate the user-${error?.message}`);
      req.error(400, `Unable to activate the user`);
    }
  }

  async createUserInBTP(user) {
    await this.connectToXsuaa();
    const idp = await this.getIdPs();

    const userPayload = {
      externalId: user.GID,
      userName: user.GID,
      emails: [
        {
          value: user.EmailAddress,
          primary: true,
        },
      ],
      active: true,
      // "name": {
      //     "givenName": "Deepthi",
      //     "familyName": "Mol-T"
      // },
      origin: idp.originKey,
      verified: true,
    };

    const btpId = await this.createUser(userPayload);
    return btpId;
  }

  //Update user active or inactive status in db
  async onActivateOrDeactivateUsers(req) {
    try {
      const userStatus = req?.params[0]?.IsActive;
      const userGID = req?.params[0]?.GID;
      const userDetails = req.data;
      userDetails.IsActive = !userStatus;
      await cds
        .tx(req)
        .run(UPDATE("UserInfo").set(userDetails).where({ GID: userGID }));
      req.notify(
        `User is ${userDetails.IsActive ? "Activated" : "Deactivated"}`,
      );
    } catch (error) {
      logger.error(`UserInfo Db update failed - ${error.message}`);
      req.error("Unable to update the status");
    }
  }

  async getUserDetails(userGID, req) {
    const userDetails = await cds
      .tx(req)
      .run(SELECT.one.from("UserInfo").where({ GID: userGID }));

    if (!userDetails) {
      return req.error(404, `User with GID ${userGID} not found`);
    }
    return userDetails;
  }

  // Assign roloe collections to a user
  async assignUserGroups(btpId, user) {
    // Build the member object following the API payload
    const member = {
      origin: user.origin,
      type: "USER",
      value: btpId,
    };
    await this.xsuaa.post("/Groups/" + "SIE_PRO_APP_USER" + "/members", member);
  }
}

// Export the class for use in other modules
module.exports = XsuaaService;
