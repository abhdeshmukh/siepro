const path = require("path");
const fs = require("fs");
const { sendEmail } = require("./emailService");

async function sendRFQResponseEmail({ ID, placeholders }, req) {
  const templateFile = "RFQ_vendor_response_en.html";
  const templatePath = path.join(
    __dirname,
    "..",
    "utils",
    "mail",
    templateFile,
  );

  if (!fs.existsSync(templatePath)) {
    req.error(`Template file not found: ${templatePath}`);
    return;
  }

  let htmlContent = fs.readFileSync(templatePath, "utf8");

  htmlContent = htmlContent
    .replace("{{data.vendor_name}}", placeholders.VendorName || "")
    .replace("{{data.deadline}}", placeholders.Deadline || "")
    .replace("{{ item.material_code }}", placeholders.MaterialCode || "")
    .replace("{{ item.matl_group }}", placeholders.MaterialGroup || "")
    .replace("{{ item.quantity }}", placeholders.Quantity || "")
    .replace("{{ item.quoted_price }}", placeholders.QuotedPrice || "")
    .replace("{{ item.delivery_date }}", placeholders.DeliveryDate || "");

  try {
    await sendEmail({
      to: "pranitha.j@siemens.com",
      subject: `Supplier Quotation Created: ${ID}`,
      text: `Quotation submitted for Supplier ${placeholders.Supplier}`,
      html: htmlContent,
    });
  } catch (err) {
    console.warn("Email failed to send:", err.message);
    throw err;
  }
}

module.exports = { sendRFQResponseEmail };
