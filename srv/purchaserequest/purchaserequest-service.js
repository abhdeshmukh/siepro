const cds = require("@sap/cds");

class PurchaseRequest extends cds.ApplicationService {
  init() {
    const {
      PurchaseRequestDetails,
      UserInfo,
      Address,
      UserPlantAssignments,
      UserCompanyCodeAssignments,
      UserPurchaseOrgAssignments,
      Attachments,
      ReportingManager,
      Configuration,
    } = this.entities;
    const staticData = {
      ItemCategories: [{ Code: "Standard" }, { Code: "Service" }],
      ProcessingStatus: [
        { Code: "SUBMIT FOR REVIEW" },
        { Code: "APPROVED" },
        { Code: "ASSIGNED" },
        { Code: "BUYER APPROVED" },
        { Code: "RFQ SEND" },
        { Code: "RFQ RESPONSE RECEIVED" },
        { Code: "PO_CREATED" },
        { Code: "PO IS RELEASED" },
      ],
    };
    for (const [entity, data] of Object.entries(staticData)) {
      this.on("READ", entity, () => data);
    }

    this.on("READ", Configuration, async (req) => {
      let notVisible = false;
      if (
        !req.user.roles?.ADMIN &&
        req.user.attr?.toBusinessRoles?.includes("Reporting Manager")
      ) {
        notVisible = true;
      }
      req.reply({
        isManager: notVisible,
      });
    });

    this.after("READ", "PurchaseRequestDetails", setVisibility);
    this.after("READ", "PurchaseRequestDetails.drafts", setVisibility);
    async function setVisibility(data) {
      if (!Array.isArray(data)) data = [data];

      for (let pr of data) {
        pr.isSubmitted = pr.Status == "SUBMITTED FOR REVIEW";
      }
    }

    this.on("READ", PurchaseRequestDetails, async (req) => {
      const user = req.user;
      const userGID = user.attr.GID;

      const userBR = user.roles;
      const allPRs = await cds.run(
        SELECT.from(PurchaseRequestDetails).where(req.query.SELECT.where),
      );
      if (userBR.ADMIN) {
        return allPRs;
      }
      if (!userGID) {
        throw Error("No GID, can't show PR's");
      }

      if (userBR["Reporting Manager"]) {
        // work as reporting manager, filter managed PR's only
        const managedPR_IDs = (
          await cds.run(
            SELECT`toPurchaseRequestDetails_ID`
              .from(ReportingManager)
              .where(`GID = '${userGID}'`),
          )
        ).map((p) => p.toPurchaseRequestDetails_ID);
        // filter by ID

        return allPRs.filter((p) => managedPR_IDs.includes(p.ID));
      }
      if (userBR["Requestor"]) {
        // work as normal requestor, send default values of PR's
        return allPRs.filter((p) => p.toUserInfo_GID == userGID);
      }

      // shouldn't be reachable
      throw Error("User is neither a Requestor or Reporting Manager");
    });

    this.on("delegatePurchaseRequest", async (req) => {
      const { ID, Email } = req.data;

      const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
      if (!emailRegex.test(Email)) {
        return req.error(400, "Invalid email format.");
      }

      return {
        success: true,
        message: `Purchase request ${ID} delegated to ${Email} successfully.`,
      };
    });

    this.before("CREATE", PurchaseRequestDetails.drafts, async (req) => {
      let user = req.user;
      const userGID = user.attr.GID ? user.attr.GID : "G123456";
      try {
        const db = cds.tx(req);

        if (!user.attr.GID) {
          user = db.run(SELECT.one.from("UserInfo").where({ GID: userGID }));
        } else {
          user = user.attr;
        }

        const [plant, company, purchaseOrg] = await Promise.all([
          db.run(
            SELECT.one.from("UserPlantAssignments").where({ GID: userGID }),
          ),
          db.run(
            SELECT.one
              .from("UserCompanyCodeAssignments")
              .where({ GID: userGID }),
          ),
          db.run(
            SELECT.one
              .from("UserPurchaseOrgAssignments")
              .where({ GID: userGID }),
          ),
        ]);

        Object.assign(req.data, {
          toUserInfo_GID: userGID,
          toUserInfo_IsActive: user.IsActive,
          RegisteredEmail1: user.EmailAddress,
          RegisteredEmail2: user.EmailAddress,
          PlantCode: plant?.Plant || null,
          CompanyCode_code: company?.CompanyCode || null,
          toPurchaseOrgs_PurchaseOrg: purchaseOrg?.PurchaseOrg || null,
          toPurchaseOrgs_GID: purchaseOrg?.GID || null,
          PurchasingOrganization: purchaseOrg?.PurchaseOrg || null,
        });
      } catch (error) {
        return req.error(
          422,
          `Failed to fetch user-related data: ${error.message || error}`,
        );
      }
    });

    this.on("ProductCopy", async (req) => {
      const ID = req.params[0].ID;
      const existingRecord = await cds.run(
        SELECT.one.from(PurchaseRequestDetails).where({ ID: ID }),
      );
      delete existingRecord.ID;
      delete existingRecord.IsActiveEntity;

      const data = {
        ID: cds.utils.uuid(),
        ...existingRecord,
      };

      const pr = await this.send({
        query: INSERT.into(PurchaseRequestDetails).entries(data),
        event: "NEW",
      });

      //return the draft
      return pr;
    });
    this.on("addAttachment", async (req) => {
      const { LineItemDetails_ID, attachmentData } = req.data;

      const file = attachmentData.file;

      if (!file) {
        return req.error(400, "No file provided.");
      }

      const attachment = await cds.run(
        INSERT.into(Attachments).entries({
          templateRequest: { ID: LineItemDetails_ID },
          name: file.name,
          contentType: file.type,
          content: file.content,
        }),
      );

      return attachment;
    });

    return super.init();
  }
}
module.exports = PurchaseRequest;
