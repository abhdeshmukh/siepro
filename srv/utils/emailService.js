const { sendMail } = require("@sap-cloud-sdk/mail-client");
const { getDestination } = require("@sap-cloud-sdk/connectivity");

async function sendEmail({ to, subject, text, html }) {
  if (!to || !subject || !text || !html) {
    throw new Error("Missing required fields: to, subject, text, or html");
  }

  let destination;
  try {
    destination = await getDestination({ destinationName: "smtpmail" });
  } catch {
    console.warn("SMTP destination not found. Using fallback (mock).");
    destination = {
      name: "mock-smtpmail",
      url: "smtp://mock.smtp.server.com",
      username: "test",
      password: "test",
      originalProperties: {
        "mail.smtp.from": "mock@example.com",
      },
    };
    return "Email would be sent (mocked due to destination resolution failure).";
  }

  const MailConfig = {
    html,
    to,
    subject,
    text,
    from:
      destination.originalProperties?.["mail.smtp.from"] ||
      "noreply@example.com",
  };

  await sendMail({ destinationName: destination.name }, [MailConfig]);
  return "Mail Sent";
}

module.exports = { sendEmail };
