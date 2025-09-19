const cds = require("@sap/cds");

class QesService extends cds.ApplicationService {
  init() {
    const { QesDetails } = this.entities;

    const staticData = {
      QesForTypes: [
        { Code: "Project" },
        { Code: "Factory" },
        { Code: "IndirectMaterials" },
      ],
      QesStatus: [
        { Code: "Rejected" },
        { Code: "Complete" },
        { Code: "In Transit" },
        { Code: "Updated" },
        { Code: "Cancelled" },
      ],
      QesTypes: [
        { Code: "New" },
        { Code: "Update" },
        { Code: "Copy" },
        { Code: "Cancel" },
      ],
      ApplicableQESFormTemplates: [
        { Code: "TemplateWith1WBSElements" },
        { Code: "TemplateWith5WBSElements" },
      ],
      NatureOfQesTypes: [
        { Code: "Material" },
        { Code: "Service" },
        { Code: "MaterialandServices" },
      ],
      NatureOfService: [
        { Code: "A-Contractor" },
        { Code: "B-Service Partner" },
        { Code: "C-Short Time Partner/ Service Provider" },
        { Code: "D-Transport Service Provider" },
        { Code: "E1-Manpower Service Provider" },
        { Code: "E2-Manpower Supply/ Payroll Agency" },
        { Code: "F-Other Service Provider" },
      ],
      CostCollectorTypes: [{ Code: " WBS Element" }, { Code: "Sales Order" }],
      DeliveryStatesIndia: [{ Code: "In" }],
      OrderNumbers: [{ Code: " Sales" }, { Code: "Service" }],
      //Todo:Need to replace with actual data for PlaceHolder
      SystemEarthing: [{ Code: "PlaceHolderA" }, { Code: "PlaceHolderB" }],

      VoltageGrade: [{ Code: "PlaceHolderA" }, { Code: "PlaceHolderB" }],

      Insulation: [{ Code: "PlaceHolderA" }, { Code: "PlaceHolderB" }],

      Armoured: [{ Code: "PlaceHolderA" }, { Code: "PlaceHolderB" }],

      Armouring: [{ Code: "PlaceHolderA" }, { Code: "PlaceHolderB" }],
      ConductorMaterial: [{ Code: "PlaceHolderA" }, { Code: "PlaceHolderB" }],
      InnerSheath: [{ Code: "PlaceHolderA" }, { Code: "PlaceHolderB" }],
      OuterSheath: [{ Code: "PlaceHolderA" }, { Code: "PlaceHolderB" }],
      Screening: [{ Code: "PlaceHolderA" }, { Code: "PlaceHolderB" }],

      MaterialAndSizeOfScreening: [
        { Code: "PlaceHolderA" },
        { Code: "PlaceHolderB" },
      ],
      SupplierApprovedTypes: [{ Code: "Yes" }, { Code: "No" }, { Code: "NA" }],
      VendorrecommTypes: [{ Code: "Yes" }, { Code: "No" }, { Code: "NA" }],
      VendorpricelevelTypes: [
        { Code: "L1" },
        { Code: "L2" },
        { Code: "L3" },
        { Code: "L4" },
      ],
    };

    for (const [entity, data] of Object.entries(staticData)) {
      this.on("READ", entity, () => data);
    }

    this.after("CREATE", "QesDetails", async (req) => {
      const companyCode = "CC01";
      const processCode = "QES";
      const now = new Date();
      const yearSuffix = now.getFullYear().toString().slice(-2); // e.g. "25"
      const prefix = `${companyCode}${yearSuffix}${processCode}`; // e.g. CC0125QES

      const result = await cds.run(
        SELECT.one
          .from(QesDetails)
          .columns("QesNumber")
          .where({ QesNumber: { like: `${prefix}%` } })
          .orderBy("QesNumber desc"),
      );

      let sequence = 1;
      if (result?.QesNumber) {
        const lastQesNumber = result.QesNumber;
        const lastSeqStr = lastQesNumber.slice(-5); // last 5 digits
        sequence = parseInt(lastSeqStr, 10) + 1;
      }

      const paddedSeq = sequence.toString().padStart(5, "0"); // 00001
      const newQesNumber = `${prefix}${paddedSeq}`; // CC0125QES00001

      req.data.QesNumber = newQesNumber;
    });

    return super.init();
  }
}

module.exports = QesService;
