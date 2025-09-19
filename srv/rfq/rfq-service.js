const cds = require("@sap/cds");
const fs = require("fs");
const path = require("path");
const sendEmailHandler = require("../utils/sendEmail.handler");
const { sendRFQResponseEmail } = require("../utils/sendRFQResponseEmail");

const sendRFQDeclineNotificationEmail = require("../utils/sendRFQDeclineNotificationEmail");

const { sendMail } = require("@sap-cloud-sdk/mail-client");
const { getDestination } = require("@sap-cloud-sdk/connectivity");

class RfqService extends cds.ApplicationService {
  async init() {
    const {
      SupplierQuotation,
      RfqRequest,
      Bidders,
      QuotationItem,
      RFQItem,
      NegotiationItem,
    } = this.entities;
    const db = await cds.connect.to("db");

    this.on("RfqCopy", async (req) => {
      const ID = req.params[0].ID;
      const existingRecord = await cds.run(
        SELECT.one.from(RfqRequest).where({ ID: ID }),
      );

      delete existingRecord.ID;
      delete existingRecord.IsActiveEntity;

      const data = {
        ID: cds.utils.uuid(),
        ...existingRecord,
      };

      const rfq = await this.send({
        query: INSERT.into(RfqRequest).entries(data),
        event: "NEW",
      });

      return rfq;
    });

    this.on("createRFQ", async (req) => {
      const prNumber = req?.data?.prNumber;
      const lineItemId = req?.data?.lineItemID;
      // Fetch all lineIem items related to the PR
      const lineItem = await cds.run(
        SELECT.from("LineItemDetails").where({
          ID: lineItemId,
          toPurchaseRequestDetails_ID: prNumber,
        }),
      );

      const rfqId = cds.utils.uuid();

      const data = {
        ID: rfqId,
        IsActiveEntity: false,
        toRFQItem: lineItem.map((item) => ({
          ID: cds.utils.uuid(),
          Material: item.MatlGroup,
          toRFQ_ID: rfqId,
          IsActiveEntity: false,
        })),
      };
      const rfqDetails = await this.send({
        query: INSERT.into(RfqRequest).entries(data),
        event: "NEW",
      });
      return { ID: rfqDetails.ID };
    });

    this.on("createSupplierQuotation", async (req, res) => {
      const rfqId = req?.data?.RequestForQuotation_ID;
      const supplierId = req?.data?.SupplierID;

      // Fetch all RFQ items related to the RFQ
      const rfqItems = await cds.run(
        SELECT.from("RFQItem").where({ toRFQ_ID: rfqId }),
      );

      const quotationId = cds.utils.uuid();

      const data = {
        ID: quotationId,
        toSupplierQuotation_ID: rfqId,
        toSupplier_ID: supplierId,
        IsActiveEntity: false,
        toQuotationItem: rfqItems.map((item) => ({
          ID: cds.utils.uuid(),
          toRFQItem_ID: item.ID,
          toSupplierQuotation_ID: quotationId,
          ScheduleLineDeliveryDate: item.ScheduleLineDeliveryDate,
          IsActiveEntity: false,
        })),
      };
      const quotation = await this.send({
        query: INSERT.into(SupplierQuotation).entries(data),
        event: "NEW",
      });
      return { ID: quotation.ID };
    });

    this.on("addNote", async (req) => {
      try {
        const { LanguageKey, text } = req.data;

        await RfqService.createUserInDB(req);
      } catch (err) {
        req.error(500, "Internal server error: " + err.message);
      }
    });

    this.on("READ", "Bidders", (req) => {
      return cds
        .tx(req)
        .run(SELECT.from("Bidders"))
        .then((bidders) => {
          bidders.forEach((bidder) => {
            bidder.PreferredMode = "create"; // assign virtual field value here
          });
          return bidders;
        });
    });

    this.after("CREATE", "SupplierQuotation", async (req) => {
      // const { ID } = createdData;  //will implement this once the id issue got fixed
      const ID = "1";

      const rfqDetails = await cds.run(
        SELECT.one
          .from("SupplierQuotation")
          .columns("QuotationSubmissionDate", "Supplier")
          .where({ ID }),
      );

      if (!rfqDetails) {
        return req.error(404, "Quotation not found.");
      }

      const { QuotationSubmissionDate, Supplier } = rfqDetails || {};

      const quotationItems = await cds.run(
        SELECT.from("QuotationItem")
          .columns(
            "QuotationQuantity",
            "Material",
            "MaterialGroup",
            "ScheduleLineDeliveryDate",
            "TotalNetAmount",
          )
          .where({ toSupplierQuotation_ID: ID }),
      );

      const quotationItemData =
        quotationItems.length > 0 ? quotationItems[0] : null;

      const {
        QuotationQuantity,
        Material = "MAT",
        MaterialGroup,
        ScheduleLineDeliveryDate,
        TotalNetAmount,
      } = quotationItemData || {};

      const placeholders = {
        Deadline: QuotationSubmissionDate,
        VendorName: Supplier,
        MaterialCode: Material,
        MaterialGroup: MaterialGroup,
        Quantity: QuotationQuantity,
        QuotedPrice: TotalNetAmount,
        DeliveryDate: ScheduleLineDeliveryDate,
      };

      try {
        await sendRFQResponseEmail({ ID, placeholders });
      } catch (err) {
        console.warn(
          "Quotation created but email sending failed:",
          err.message,
        );
      }
    });

    this.on("DeclineRFQ", Bidders, async (req) => {
      const bidderId = req.params[1].ID;
      try {
        const bidder = await cds.run(
          SELECT.one.from(Bidders).columns("Supplier").where({ ID: bidderId }),
        );
        if (!bidder) {
          return req.error(404, `Bidder with ID ${bidderId} not found`);
        }

        await cds.run(
          UPDATE(Bidders)
            .set({ BidderResponseStatus: "Declined - Declined to participate" })
            .where({ ID: bidderId }),
        );
        const ID = req.params[0].ID;
        const { Supplier } = bidder || {};

        const quotationItems = await cds.run(
          SELECT.from(RFQItem)
            .columns("ScheduleLineOrderQuantity", "Material", "MaterialGroup")
            .where({ toRFQItem_ID: ID }),
        );

        const materialData = quotationItems.map((item) => ({
          material_code: item.Material,
          material_group: item.MaterialGroup,
          quantity: item.ScheduleLineOrderQuantity,
          Description: "",
        }));

        const placeholders = {
          vendor: Supplier,
          material: materialData,
          buyer: "Buyer Name",
          template_name: "RFQ Template Name",
          application_link: "",
        };

        try {
          await sendRFQDeclineNotificationEmail({ ID: ID, placeholders });
        } catch (err) {
          req.warn("Bidder declined but email sending failed:", err.message);
        }

        return {
          ID: bidderId,
          BidderResponseStatus: "Declined - Declined to participate",
        };
      } catch (err) {
        req.error("Error in DeclineRFQ handler:", err);
      }
    });

    this.on("sendNegotiation", async (req) => {
      const {
        negotiationItemId,
        finalPrice,
        buyerCounterOffer,
        buyerRemarks,
        finalPaymentTerms,
        finalPackingCharge,
        finalFreightCharge,
        negotiationStatus,
      } = req.data;

      const requiredFields = [
        "finalPrice",
        "buyerCounterOffer",
        "buyerRemarks",
        "finalPaymentTerms",
        "finalPackingCharge",
        "finalFreightCharge",
        "negotiationStatus",
      ];

      const missing = requiredFields.filter((field) => req.data[field] == null);

      if (missing.length > 0) {
        console.warn(`Missing fields: ${missing.join(", ")}`);
        return {
          error: true,
          message: `Missing required fields: ${missing.join(", ")}`,
        };
      }

      try {
        await UPDATE(NegotiationItem)
          .set({
            finalPrice,
            buyerCounterOffer,
            buyerRemarks,
            finalPaymentTerms,
            finalPackingCharge,
            finalFreightCharge,
            negotiationStatus,
          })
          .where({ ID: negotiationItemId });

        console.log("Negotiation data saved:", req.data);

        return {
          success: true,
          message: "Negotiation updated and sent successfully",
        };
      } catch (error) {
        console.error("DB update failed:", error);
        return {
          error: true,
          message: "Failed to update negotiation. Please try again later.",
        };
      }
    });

    this.on("createQuotation", async (req) => {
      const rfq = await cds.run(
        SELECT.one.from(RfqRequest).where({ ID: req.params[0].ID }),
      );

      if (!rfq) {
        req.error(404, "RFQ not found.");
      }

      if (rfq.RFQLifecycleStatus === "Published") {
        req.reject(400, "Quotation cannot be created for Published RFQs.");
      }

      // TODO: Add your quotation creation logic here
      req.info(200, "Quotation creation logic to be implemented.");
      return;
    });

    return super.init();
  }

  async createUserInDB(req) {
    try {
      const payload = req.data;
      await cds.tx(req).run(INSERT(payload).into("Notes"));
      req.notify("Data Uploaded Successfully");
    } catch (err) {
      req.error(400, `${err.message} - Data not inserted into table`);
    }
  }
}

module.exports = RfqService;
