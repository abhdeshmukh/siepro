const path = require("path");
const fs = require("fs");
const handlebars = require("handlebars");
const { sendEmail } = require("../utils/emailService");

async function sendRFQResponseEmail({ ID, placeholders }) {
  const templateFile = "RFQ_vendor_response_en.html";
  const templatePath = path.join(
    __dirname,
    "..",
    "utils",
    "mail",
    templateFile,
  );

  if (!fs.existsSync(templatePath)) {
    throw new Error(`Template file not found: ${templatePath}`);
  }

  const templateSource = fs.readFileSync(templatePath, "utf8");
  const template = handlebars.compile(templateSource);
  const htmlContent = template({ data: placeholders });

  await sendEmail({
    to: "pranitha.j@siemens.com", // Replace with dynamic buyer email
    subject: `Supplier Quotation Created: ${ID}`,
    text: `Quotation submitted for Supplier ${placeholders.vendor_name}`,
    html: htmlContent,
  });
}

module.exports = { sendRFQResponseEmail };
