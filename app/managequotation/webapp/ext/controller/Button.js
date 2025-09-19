sap.ui.define(["sap/m/MessageToast"], function (MessageToast) {
  "use strict";

  return {
    onSubmit: function (oEvent) {
      MessageToast.show("Custom handler invoked.");
    },
    onAward: function () {
      MessageToast.show("Custom handler invoked.");
    },
  };
});
