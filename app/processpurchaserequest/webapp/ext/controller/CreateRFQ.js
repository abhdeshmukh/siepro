sap.ui.define(["sap/m/MessageToast"], function () {
  "use strict";

  return {
    CreateRFQ: async function (oBindingContext, aSelectedContexts) {
      if (aSelectedContexts.length === 0) return;

      const selectedData = aSelectedContexts[0].getObject();

      const navService = await sap.ushell.Container.getServiceAsync(
        "CrossApplicationNavigation",
      );

      const navParams = {
        prNumber: [selectedData.ID],
        lineItemID: [selectedData.LineItemID],
      };

      navService.toExternal({
        target: {
          semanticObject: "rfqcreation",
          action: "manage",
        },
        params: navParams,
      });
    },
  };
});
