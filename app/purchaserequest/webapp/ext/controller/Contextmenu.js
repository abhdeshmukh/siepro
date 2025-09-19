sap.ui.define(["sap/m/MessageToast"], function (MessageToast) {
  "use strict";

  return {
    onCopyToCreate: function (oEvent) {
      MessageToast.show("Custom handler invoked.");
    },
    onArchive: function () {
      MessageToast.show("Custom handler invoked.");
    },
    onTransactionHistory: function () {
      MessageToast.show("Custom handler invoked.");
    },
    onChangeDeligation: function () {
      MessageToast.show("Custom handler invoked.");
    },
  };
});
