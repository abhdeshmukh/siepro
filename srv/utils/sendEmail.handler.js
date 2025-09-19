const { sendMail } = require("@sap-cloud-sdk/mail-client");
const cds = require("@sap/cds");
const path = require("path");
const fs = require("fs");
const { getDestination } = require("@sap-cloud-sdk/connectivity");

async function sendEmailHandler(req) {
  const {
    to,
    subject,
    text,
    description,
    quantity,
    vendor,
    deliverydate,
    poItemNumber,
    category,
  } = req.data;

  const { getDestination } = require("@sap-cloud-sdk/connectivity");
  const destination = await getDestination({ destinationName: "smtpmail" });

  if (!to || !subject || !text) {
    return req.error(400, "Missing required fields: email, subject, body");
  }

  const language = req.data.language || "en"; // Fallback to 'en' as default language

  const poNumber = text;
  const poDeliDetails = await cds
    .transaction(req)
    .run(
      SELECT.from("PoDeliConfirmationLineItem")
        .columns(
          "MaterialCode",
          "Currency",
          "Uom",
          "Indicator",
          "HsnSacCode",
          "Price",
          "ConfirmedQuantity",
          "LineItemIdId",
          "ConfirmedDeliDate",
        )
        .where({ PoNumber: poNumber }),
    );

  if (!poDeliDetails.length) {
    return req.error(
      404,
      `No delivery confirmation details found for PoNumber: ${poNumber}`,
    );
  }
  const {
    MaterialCode,
    Currency,
    Uom,
    Indicator,
    HsnSacCode,
    LineItemIdId,
    Price,
    ConfirmedQuantity,
    ConfirmedDeliDate,
  } = poDeliDetails[0];

  const PoConfirmation = await cds
    .transaction(req)
    .run(
      SELECT.from("PoConfirmation")
        .columns(
          "CompanyCode",
          "VendorIdId",
          "PoIdId",
          "ActualDeliveryDate",
          "Buyer",
        )
        .where({ PoNumber: poNumber }),
    );

  if (!PoConfirmation.length) {
    return req.error(
      404,
      `No Po confirmation details found for PoNumber: ${poNumber}`,
    );
  }
  ("Buyer");
  const { CompanyCode, VendorIdId, PoIdId, ActualDeliveryDate, Buyer } =
    PoConfirmation[0];

  // Determine the template file based on the subject
  let templateFile;
  switch (category) {
    case "LA":
      templateFile = `POAcknowledgeVendor_${language}.html`;
      break;
    case "AB":
      templateFile = `PODeliveryConf_${language}.html`;
      break;
    default:
      templateFile = `Mail_${language}.html`; // Default template
      break;
  }

  const templatePath = path.join(__dirname, "mail", templateFile);

  let htmlContent;
  try {
    htmlContent = fs.readFileSync(templatePath, "utf8");
  } catch (error) {
    // If the specified language file is not found, default to English
    const defaultTemplatePath = path.join(__dirname, "mail", `mail_en.html`);
    htmlContent = fs.readFileSync(defaultTemplatePath, "utf8");
  }
  // Define placeholders with data
  const placeholders = {
    DocumentType: req.data.DocumentType || "defaultType",
    DocumentID: text,
    Step: subject,
    Supplier: vendor,
    Quantity: quantity,
    Requisitioner: req.data.Requisitioner,
    PRDescription: description,
    Organization: req.data.Organization || "Siemmens",
    link: req.data.link || "http://example.com",
    POItemNumber: poItemNumber || "",
    DeliveryDate: deliverydate || "",
    Currency: Currency || "",
    Indicator: Indicator || "",
    Material: MaterialCode || "",
    HSNSAC: HsnSacCode || "",
    UnitOfMeasure: Uom || "",
    LineItemIdId: LineItemIdId || "",
    CompanyCode: CompanyCode || "",
    PoId: PoIdId || "",
    Vendor: VendorIdId || "",
    ActualDeliveryDate: ActualDeliveryDate || "",
    Buyer: Buyer || "",
    Price: Price || "",
    ConfirmedQuantity: ConfirmedQuantity || "",
    ConfirmedDeliDate: ConfirmedDeliDate || "",
  };

  // Replace placeholders in the HTML template
  let formattedHtml = htmlContent
    .replace("{{Buyer}}", placeholders.Buyer ?? "{{Buyer}}")
    .replace(
      "{{DocumentType}}",
      placeholders.DocumentType ?? "{{DocumentType}}",
    )
    .replace("{{DocumentID}}", placeholders.DocumentID ?? "{{DocumentID}}")
    .replace("{{Step}}", placeholders.Step ?? "{{Step}}")
    .replace("{{Supplier}}", placeholders.Supplier ?? "{{Supplier}}")
    .replace("{{Quantity}}", placeholders.Quantity ?? "{{Quantity}}")
    .replace(
      "{{Requisitioner}}",
      placeholders.Requisitioner ?? "{{Requisitioner}}",
    )
    .replace(
      "{{PRDescription}}",
      placeholders.PRDescription ?? "{{PRDescription}}",
    )
    .replace(
      "{{Organization}}",
      placeholders.Organization ?? "{{Organization}}",
    )
    .replace("{{link}}", placeholders.link ?? "{{link}}")
    .replace(
      "{{POItemNumber}}",
      placeholders.POItemNumber ?? "{{POItemNumber}}",
    )
    .replace("{{Value}}", placeholders.Value ?? "{{Value}}")
    .replace("{{Currency}}", placeholders.Currency ?? "{{Currency}}")
    .replace("{{Indicator}}", placeholders.Indicator ?? "{{Indicator}}")
    .replace("{{Material}}", placeholders.Material ?? "{{Material}}")
    .replace("{{HSNSAC}}", placeholders.HSNSAC ?? "{{HSNSAC}}")
    .replace(
      "{{UnitOfMeasure}}",
      placeholders.UnitOfMeasure ?? "{{UnitOfMeasure}}",
    )
    .replace(
      "{{LineItemIdId}}",
      placeholders.LineItemIdId ?? "{{LineItemIdId}}",
    )
    .replace("{{PoId}}", placeholders.PoId ?? "{{PoId}}")
    .replace("{{CompanyCode}}", placeholders.CompanyCode ?? "{{CompanyCode}}")
    .replace("{{Vendor}}", placeholders.Vendor ?? "{{Vendor}}")
    .replace(
      "{{ActualDeliveryDate}}",
      placeholders.ActualDeliveryDate ?? "{{ActualDeliveryDate}}",
    )
    .replace("{{Buyer}}", placeholders.Buyer ?? "{{Buyer}}")
    .replace("{{Price}}", placeholders.Price ?? "{{Price}}")
    .replace(
      "{{ConfirmedQuantity}}",
      placeholders.ConfirmedQuantity ?? "{{ConfirmedQuantity}}",
    )
    .replace(
      "{{ConfirmedDeliDate}}",
      placeholders.ConfirmedDeliDate ?? "{{ConfirmedDeliDate}}",
    );

  try {
    const MailConfig = {
      html: formattedHtml,
      to: to, // Alter to your chosen Email to test Here
      subject: subject,
      text: text,
      from: destination.originalProperties["mail.smtp.from"],
    };

    await sendMail({ destinationName: "smtpmail" }, [MailConfig]);
    return "Mail Sent";
  } catch (error) {
    console.error("Error sending email:", error);
    return req.error(500, "Error sending email");
  }
}

module.exports = sendEmailHandler;
