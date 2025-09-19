const cds = require("@sap/cds");
const sendEmailHandler = require("../utils/sendEmail.handler");

module.exports = (srv) => {
  srv.on("sendEmail", sendEmailHandler);
};
