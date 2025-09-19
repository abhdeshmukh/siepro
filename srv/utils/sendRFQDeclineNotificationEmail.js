const { sendEmail } = require("./emailService");

async function sendRFQDeclineNotificationEmail({
  rfq,
  materialItems,
  vendor,
  buyer,
  applicationLink,
}) {
  if (!rfq) {
    throw new Error(
      "RFQ object is undefined in sendRFQDeclineNotificationEmail.",
    );
  }

  const placeholders = {
    "data.buyer": buyer || "Unknown Buyer",
    "data.vendor": vendor || "Unknown Vendor",
    "data.template_name": rfq.template_name || "Default RFQ Template",
    "data.application_link": applicationLink || "#",
    "data.material": (materialItems || []).map((item) => ({
      material_code: item.material_code,
      material_group: item.material_group,
      Description: item.Description,
      quantity: item.quantity,
    })),
  };

  return await sendEmail({
    to: "buyer.email@company.com", // Replace with dynamic logic if needed
    subject: `Quotation Declined for RFQ ${rfq.ID || "Unknown"}`,
    text: `Quotation Declined for RFQ ${rfq.ID || "Unknown"}`,
    templateName: "Decline_RFQ_response",
    language: "en",
    placeholders,
  });
}

module.exports = sendRFQDeclineNotificationEmail;
