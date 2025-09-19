sap.ui.define(["sap/m/MessageToast"], function (MessageToast) {
  "use strict";

  return {
    onCreate: async function (oBindingContext, aSelectedContexts) {
      if (aSelectedContexts.length === 0) return;

      const selectedData = aSelectedContexts[0].getObject();
      const ID = oBindingContext.getObject().ID;
      const navService = await sap.ushell.Container.getServiceAsync(
        "CrossApplicationNavigation",
      );

      const navParams = {
        //preferredMode: ["create"] for opening page in create mode
        RequestForQuotation_ID: [ID],
        SupplierID: [selectedData.ID],
      };

      navService.toExternal({
        target: {
          semanticObject: "SupplierQuotation",
          action: "create",
        },
        params: navParams,
      });
    },
    enableQuotation: function (oBindingContext, aSelectedContexts) {
      const oStatus = oBindingContext?.getObject()?.RFQLifecycleStatus;
      if (oStatus === "Published") {
        return true;
      }
      return false;
    },
  };
});
