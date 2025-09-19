const XsuaaService = require("./handlers/xsuaa-service.handlers");
const cds = require("@sap/cds");
const AdminServiceHandler = require("./handlers/adminService.handler");
const { createPayloadFormat, logger } = require("./handlers/admin.util");

class AdminService extends cds.ApplicationService {
  async init() {
    const { UserInfo } = this.entities;
    const adminServiceHandler = new AdminServiceHandler();
    const xsuaaService = new XsuaaService();

    this.before("CREATE", UserInfo, async (req) => {
      logger.info("BTP user creation process started");
      await xsuaaService.beforeCreateUser(req);
    });

    this.on("createUser", UserInfo, async (req) => {
      try {
        const { GID, EmailAddress, MobileNumber } = req.data;
        const validations = [
          {
            test: /^[a-zA-Z\d]{0,10}$/,
            value: GID,
            error:
              "Invalid GID. It must be alphanumeric and up to 10 characters.",
          },
          {
            test: /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/,
            value: EmailAddress,
            error: "Invalid Email Address. Please provide a valid email.",
          },
          {
            test: /^[0-9]{10}$/,
            value: MobileNumber,
            error: "Invalid Mobile Number. It must be exactly 10 digits.",
          },
        ];
        validations.forEach(({ test, value, error }) => {
          if (!test.test(value)) req.error(400, error);
        });

        await xsuaaService.createUserInDB(req);
      } catch (err) {
        logger.error("Error in createUser handler:", err.message);
        req.error(500, "Internal server error: " + err.message);
      }
    });

    this.before("createUser", UserInfo, async (req) => {
      if (!req?.data) {
        logger.error(`Empty payload records - ${req?.data}`);
        req.error(404, `Empty payload records`);
      }
      const formattedUserPayload = createPayloadFormat(req.data);
      req.data = formattedUserPayload;
      await xsuaaService.beforeCreateUser(req);
    });

    this.before("activateOrDeActivateUser", UserInfo, async (req) => {
      const userStatus = req?.params[0]?.IsActive;
      if (userStatus) {
        await xsuaaService.beforeDeActivateUser(req);
      } else {
        await xsuaaService.beforeActivateUser(req);
      }
    });

    this.on("activateOrDeActivateUser", UserInfo, async (req) => {
      await xsuaaService.onActivateOrDeactivateUsers(req);
    });

    async function setVisibility(data) {
      if (!Array.isArray(data)) data = [data];

      for (let user of data) {
        await updateFieldVisibility(user);
      }
    }

    async function updateFieldVisibility(user) {
      const role = await cds.run(
        SELECT.one
          .from("UserRolesAssignments")
          .columns("BusinessRole")
          .where({ GID: user.GID }),
      );
      user.FieldVisibility = role?.BusinessRole !== "Requestor";
    }

    this.after("READ", "UserInfo", setVisibility);
    this.after("READ", "UserInfo.drafts", setVisibility);

    this.before(["CREATE", "UPDATE"], "UserInfo.drafts", async (req) => {
      if (req.data.GID) {
        await updateFieldVisibility(req.data);
      }
    });

    this.before(
      "addDivision",
      async (req) => await adminServiceHandler.beforeAdd(req),
    );

    this.on(
      "addDivision",
      async (req) =>
        await adminServiceHandler.addData(req, "PurchaseOrganizations"),
    );

    this.before(
      "addPlants",
      async (req) => await adminServiceHandler.beforeAdd(req),
    );

    this.on(
      "addPlants",
      async (req) => await adminServiceHandler.addData(req, "Plants"),
    );

    this.before(
      "addCompany",
      async (req) => await adminServiceHandler.beforeAdd(req),
    );

    this.on(
      "addCompany",
      async (req) => await adminServiceHandler.addData(req, "CompanyCodes"),
    );

    this.before(
      "addESN",
      async (req) => await adminServiceHandler.beforeAdd(req),
    );

    this.on(
      "addESN",
      async (req) => await adminServiceHandler.addData(req, "EsnData"),
    );

    this.before(
      "addGLAccounts",
      async (req) => await adminServiceHandler.beforeAdd(req),
    );

    this.on(
      "addGLAccounts",
      async (req) => await adminServiceHandler.addData(req, "GLAccounts"),
    );

    this.before(
      "addCostCenter",
      async (req) => await adminServiceHandler.beforeAdd(req),
    );

    this.on(
      "addCostCenter",
      async (req) => await adminServiceHandler.addData(req, "CostCenters"),
    );

    this.before(
      "addPartnerCodes",
      async (req) => await adminServiceHandler.beforeAdd(req),
    );

    this.on(
      "addPartnerCodes",
      async (req) => await adminServiceHandler.addData(req, "PartnerCodes"),
    );

    this.before(
      "addPackingCodes",
      async (req) => await adminServiceHandler.beforeAdd(req),
    );

    this.on(
      "addPackingCodes",
      async (req) => await adminServiceHandler.addData(req, "PackingCodes"),
    );

    this.before(
      "addPaymentTerms",
      async (req) => await adminServiceHandler.beforeAdd(req),
    );

    this.on(
      "addPaymentTerms",
      async (req) => await adminServiceHandler.addData(req, "PaymentTerms"),
    );

    this.before(
      "addConfControl",
      async (req) => await adminServiceHandler.beforeAdd(req),
    );

    this.on(
      "addConfControl",
      async (req) => await adminServiceHandler.addData(req, "ConfControl"),
    );

    this.before(
      "addYAPartners",
      async (req) => await adminServiceHandler.beforeAdd(req),
    );

    this.on(
      "addYAPartners",
      async (req) => await adminServiceHandler.addData(req, "YAPartners"),
    );

    this.before(
      "addShippingCodes",
      async (req) => await adminServiceHandler.beforeAdd(req),
    );

    this.on(
      "addShippingCodes",
      async (req) => await adminServiceHandler.addData(req, "ShippingCodes"),
    );

    this.before(
      "addEHS",
      async (req) => await adminServiceHandler.beforeAdd(req),
    );

    this.on(
      "addEHS",
      async (req) => await adminServiceHandler.addData(req, "EHS"),
    );

    this.before(
      "addEHS",
      async (req) => await adminServiceHandler.beforeAdd(req),
    );

    this.before(
      "addEHS",
      async (req) => await adminServiceHandler.ValidateDates(req),
    );

    this.on(
      "addEHS",
      async (req) => await adminServiceHandler.addData(req, "EHS"),
    );

    this.before(
      "addPOThreshold",
      async (req) => await adminServiceHandler.beforeAdd(req),
    );

    this.before(
      "addPOThreshold",
      async (req) => await adminServiceHandler.validateThresholdValues(req),
    );

    this.on(
      "addPOThreshold",
      async (req) => await adminServiceHandler.addData(req, "POThreshold"),
    );

    this.before(
      "addTaxCodes",
      async (req) => await adminServiceHandler.beforeAdd(req),
    );

    this.on(
      "addTaxCodes",
      async (req) => await adminServiceHandler.addData(req, "TaxCodes"),
    );

    this.before(
      "addGBK",
      async (req) => await adminServiceHandler.beforeAdd(req),
    );

    this.on(
      "addGBK",
      async (req) => await adminServiceHandler.addData(req, "GBK"),
    );

    this.before(
      "addDocumentTypes",
      async (req) => await adminServiceHandler.beforeAdd(req),
    );

    this.on(
      "addDocumentTypes",
      async (req) => await adminServiceHandler.addData(req, "DocumentTypes"),
    );

    this.before(
      "addConditionTypes",
      async (req) => await adminServiceHandler.beforeAdd(req),
    );

    this.on(
      "addConditionTypes",
      async (req) => await adminServiceHandler.addData(req, "ConditionTypes"),
    );

    this.before(
      "addServiceMaterials",
      async (req) => await adminServiceHandler.beforeAdd(req),
    );

    this.on(
      "addServiceMaterials",
      async (req) => await adminServiceHandler.addData(req, "ServiceMaterials"),
    );

    this.before(
      "addESNService",
      async (req) => await adminServiceHandler.beforeAdd(req),
    );

    this.on(
      "addESNService",
      async (req) => await adminServiceHandler.addData(req, "ESNService"),
    );

    this.before(
      "addClauses",
      async (req) => await adminServiceHandler.beforeAdd(req),
    );

    this.on(
      "addClauses",
      async (req) => await adminServiceHandler.addData(req, "Clauses"),
    );

    this.before(
      "addQESMatrix",
      async (req) => await adminServiceHandler.beforeAdd(req),
    );

    this.on(
      "addQESMatrix",
      async (req) => await adminServiceHandler.addData(req, "QESMatrix"),
    );

    this.before(
      "addPOConfirmationVendor",
      async (req) => await adminServiceHandler.beforeAdd(req),
    );

    this.on(
      "addPOConfirmationVendor",
      async (req) =>
        await adminServiceHandler.addData(req, "POConfirmationVendor"),
    );

    return super.init();
  }
}

module.exports = AdminService;
