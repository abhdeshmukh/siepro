sap.ui.define(["sap/m/MessageToast"], function (MessageToast) {
  "use strict";

  return {
    onView: async function (oBindingContext, aSelectedContexts) {
      if (aSelectedContexts.length === 0) return;

      const selectedData = aSelectedContexts[0].getObject();

      const navService = await sap.ushell.Container.getServiceAsync(
        "CrossApplicationNavigation",
      );

      const navParams = {
        preferredMode: ["display"],
        RequestForQuotation: [selectedData.RequestForQuotation],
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
