sap.ui.define(["sap/fe/core/AppComponent"], function (AppComponent) {
  "use strict";
  return AppComponent.extend("rfq.Component", {
    metadata: {
      manifest: "json",
    },
    init: function () {
      AppComponent.prototype.init.apply(this, arguments);
      const startupParams = this.getComponentData()?.startupParameters || {};
      const prNumber = startupParams?.prNumber?.[0];
      const lineItemID = startupParams?.lineItemID?.[0];
      this._bInitialNavigationHandled = false;
      const oRouter = this.getRouter();
      // Intercept very first route matched event
      oRouter.attachBeforeRouteMatched(async (oEvent) => {
        if (this._bInitialNavigationHandled) {
          return; // already redirected
        }
        if (
          oEvent.mParameters.name === "RfqRequestList" &&
          prNumber &&
          lineItemID
        ) {
          this._bInitialNavigationHandled = true;
          try {
            const response = await fetch("/odata/v4/rfq/createRFQ", {
              method: "POST",
              headers: {
                "Content-Type": "application/json",
              },
              body: JSON.stringify({
                prNumber: prNumber,
                lineItemID: lineItemID,
              }),
            });
            if (!response.ok) {
              throw new Error("Failed to create Request for Quotation.");
            }
            const data = await response.json();
            const rfqId = data.ID;
            // Replace history to avoid back button showing the list
            this.getRouter().navTo(
              "RfqRequestObjectPage",
              {
                key: `ID=${rfqId},IsActiveEntity=false`,
              },
              true,
            ); // true = replace history
          } catch (error) {
            console.error("Error creating quotation:", error);
          }
        }
      });
    },
  });
});
