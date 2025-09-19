sap.ui.define(["sap/fe/core/AppComponent"], function (AppComponent) {
  "use strict";

  return AppComponent.extend("managequotation.Component", {
    metadata: {
      manifest: "json",
    },

    init: function () {
      AppComponent.prototype.init.apply(this, arguments);

      const startupParams = this.getComponentData()?.startupParameters || {};
      const RequestForQuotation_ID = startupParams?.RequestForQuotation_ID?.[0];
      const SupplierId = startupParams?.SupplierID?.[0];

      this._bInitialNavigationHandled = false;
      const oRouter = this.getRouter();

      // Intercept very first route matched event
      oRouter.attachBeforeRouteMatched(async (oEvent) => {
        if (this._bInitialNavigationHandled) {
          return; // already redirected
        }

        if (
          oEvent.mParameters.name === "SupplierQuotationList" &&
          RequestForQuotation_ID &&
          SupplierId
        ) {
          this._bInitialNavigationHandled = true;

          try {
            const response = await fetch(
              "/odata/v4/rfq/createSupplierQuotation",
              {
                method: "POST",
                headers: {
                  "Content-Type": "application/json",
                },
                body: JSON.stringify({
                  RequestForQuotation_ID,
                  SupplierID: SupplierId,
                }),
              },
            );

            if (!response.ok) {
              throw new Error("Failed to create Supplier Quotation.");
            }

            const data = await response.json();
            const quotationId = data.ID;

            // Replace history to avoid back button showing the list
            this.getRouter().navTo(
              "SupplierQuotationObjectPage",
              {
                key: `ID=${quotationId},IsActiveEntity=false`,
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
