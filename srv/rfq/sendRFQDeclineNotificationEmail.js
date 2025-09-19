const path = require("path");
const fs = require("fs");
const handlebars = require("handlebars");
const { sendEmail } = require("../utils/emailService");

async function sendRFQDeclineNotificationEmail({ ID, placeholders }) {
  const templateFile = "Decline_RFQ_response_en.html";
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
    subject: `RFQ Declined: ${ID}`,
    text: `RFQ Declined for Supplier ${placeholders.vendor}`,
    html: htmlContent,
  });
}

module.exports = { sendRFQDeclineNotificationEmail };
