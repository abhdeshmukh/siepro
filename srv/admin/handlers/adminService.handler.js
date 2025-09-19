const cds = require("@sap/cds");
const logger = cds.log("admin", { label: "admin-srv" });

class AdminService extends cds.ApplicationService {
  async beforeAdd(req) {
    if (!req?.data) {
      logger.error(`Empty payload - ${req?.data}`);
      return req.error(404, `Empty payload`);
    }
  }

  async addData(req, entity) {
    await cds.tx(req).run(UPSERT.into(entity).entries(req.data));
    return req.data;
  }

  async validateThresholdValues(req) {
    const { ThresholdValueLeast, ThresholdValueMost } = req.data;

    if (ThresholdValueLeast < 0 || ThresholdValueMost < 0) {
      req.error(400, "Threshold Values Must be greater than 0.");
      req.data.ThresholdValueLeast = ThresholdValueLeast;
      req.data.ThresholdValueMost = ThresholdValueMost;
    }

    if (ThresholdValueLeast === 0 || ThresholdValueMost === 0) {
      req.data.ThresholdValueMost = "";
      req.data.ThresholdValueLeast = "";
    }

    if (ThresholdValueMost < ThresholdValueLeast) {
      req.error(
        400,
        "Threshold Value Most must be greater than Threshold Value Least.",
      );
    }

    if (ThresholdValueLeast !== 0 && ThresholdValueMost !== 0) {
      req.data.ThresholdValueLeast = `${ThresholdValueLeast}—`;
      req.data.ThresholdValueMost = `${ThresholdValueMost}`;
    }
  }

  async ValidateDates(req) {
    const { LastEvalDate, EvalDueDate } = req.data;

    if (EvalDueDate <= LastEvalDate) {
      req.error(
        400,
        "Eval Due Date must be on a later date than Last Eval Date.",
      );
    }
  }
}

module.exports = AdminService;
