/* global $ */
sap.ui.define(
  [
    "sap/ui/core/mvc/Controller",
    "sap/ui/model/Filter",
    "sap/ui/model/FilterOperator",
  ],
  function (Controller, Filter, FilterOperator) {
    "use strict";

    return Controller.extend("comparerfq.controller.Quotationslist", {
      onInit() {},
      onAfterRendering: function () {
        const oComponentData = this.getOwnerComponent().getComponentData();
        const ID = oComponentData?.startupParameters?.ID?.[0];

        const rfq = oComponentData?.startupParameters?.RequestForQuotation?.[0];
        this.getRFQData(ID, rfq);

        this._oCompareButton = this.getView().byId("compareBtn");
      },

      getRFQData: function (ID, rfq) {
        var sServiceUrl = this.getOwnerComponent().getModel().sServiceUrl;
        var RfqId = ID; // or dynamically from route parameter or context
        var sUrl = sServiceUrl + "/RfqRequest?$expand=toBidders";

        $.ajax({
          url: sUrl,
          type: "GET",
          contentType: "application/json",
          headers: {
            Accept: "application/json",
          },
          success: function (oData) {
            console.log("All RFQ Data:", oData);

            var filteredRFQ = oData.value.find((item) => item.ID === RfqId);

            if (filteredRFQ) {
              console.log("Filtered RFQ:", filteredRFQ);

              // Example: bind to model or do something with the data
              var oModel = new sap.ui.model.json.JSONModel(filteredRFQ);
              this.getView().setModel(oModel, "rfq");
              var RFQPublishingDate = filteredRFQ.RFQPublishingDate;
              var RFQLifecycleStatus = filteredRFQ.RFQLifecycleStatus;
              var QuotationDeadline = filteredRFQ.QuotationDeadline;
              var TargetAmount = filteredRFQ.TargetAmount;
              var createdBy = filteredRFQ.createdBy;
              var createdOn = filteredRFQ.createdAt;
              var Bidders = filteredRFQ.toBidders.length;

              if (RfqId) {
                this.byId("publishingDateText").setText(RFQPublishingDate);
                this.byId("_IDGenObjectNumber2").setNumber(RFQLifecycleStatus);
                this.byId("_IDGenObjectNumber3").setNumber(QuotationDeadline);
                this.byId("createdByText").setText(createdBy);
                this.byId("createdOnText").setText(createdOn);
                this.byId("_IDGenHarveyBallMicroChart").setTotal(Bidders);

                var oChartData1 = this.byId("_IDGenComparisonMicroChartData1");
                var oChartData2 = this.byId("_IDGenComparisonMicroChartData2");

                // Example data
                var targetAmount = parseFloat(TargetAmount);

                // Set programmatically
                oChartData1.setValue(targetAmount);
                oChartData1.setDisplayValue(targetAmount + " GBP");

                this.byId("rfqInput").setValue(rfq);
                setTimeout(() => {
                  this._filterTableByRFQ(rfq);
                }, 0);
              }
            } else {
              console.warn("RFQ with ID " + ID + " not found.");
            }
          }.bind(this),

          error: function (oError) {
            console.error("Error fetching RFQ by ID:", oError);
          },
        });
      },

      onAwardPress: function () {
        var aSelectedPaths = this.getOwnerComponent().aSelectedItems;
        if (!aSelectedPaths || aSelectedPaths.length !== 1) {
          sap.m.MessageToast.show(
            "Please select exactly one quotation to award.",
          );
          return;
        }

        var sSelectedPath = aSelectedPaths[0];
        // Extract entity key from the path
        var regex = /SupplierQuotation\(([^)]+)\)/;
        var match = sSelectedPath.match(regex);
        if (!match || match.length < 2) {
          sap.m.MessageToast.show("Invalid selection path.");
          return;
        }
        var sKey = match[1]; // e.g. guid'1234-...'

        var oModel = this.getView().getModel();
        var sServiceUrl = oModel.sServiceUrl; // your OData service root URL

        var sUrl = sServiceUrl + "/SupplierQuotation(" + sKey + ")";

        // Data to update
        var oUpdatedData = {
          QtnLifecycleStatus_Text: "Awarded",
        };

        $.ajax({
          url: sUrl,
          type: "PATCH",
          contentType: "application/json",
          data: JSON.stringify(oUpdatedData),
          headers: {
            Accept: "application/json",
          },
          success: function () {
            sap.m.MessageToast.show("Quotation successfully awarded.");
            var oTable = this.byId("idQuotationTable");
            if (oTable) {
              var oBinding = oTable.getBinding("items");
              if (oBinding) {
                oBinding.refresh();
              }
            }
          }.bind(this),

          error: function (oError) {
            sap.m.MessageBox.error(
              "Failed to update quotation. See console for details.",
            );
            console.error("Update Error:", oError);
          },
        });
      },

      _filterTableByRFQ: function (rfq) {
        const oTable = this.byId("idQuotationTable");
        const oBinding = oTable.getBinding("items");

        // Create filter for RFQ
        const oFilter = new sap.ui.model.Filter(
          "RequestForQuotation",
          sap.ui.model.FilterOperator.EQ,
          rfq,
        );

        // Create sorter for TotalNetAmount descending
        const oSorter = new sap.ui.model.Sorter(
          "TotalNetAmount",
          /* descending = */ true,
        );

        // Apply filter and sorter
        oBinding.filter([oFilter]);
        oBinding.sort(oSorter);

        setTimeout(() => {
          const aFilteredContexts = oBinding.getContexts();
          const aFilteredData = aFilteredContexts.map((ctx) => ctx.getObject());
          const minAmount = Math.min(
            ...aFilteredData.map((item) => item.TotalNetAmount || 0),
          );

          console.log("Highest TotalNetAmount:", minAmount);
          console.log("Filtered Data:", aFilteredData);
          this.byId("_IDGenComparisonMicroChartData2").setDisplayValue(
            minAmount + " GBP",
          );
          this.byId("_IDGenComparisonMicroChartData2").setValue(minAmount);
        }, 100);
      },

      onToNextPage: function () {
        this.getOwnerComponent().getRouter().navTo("comparison");
      },

      onSelection: function (oEvent) {
        var iSelectedItemsCount, bShowCompareButton, bEnableAwardButton;

        // Get selected item paths
        this.getOwnerComponent().aSelectedItems = oEvent
          .getSource()
          .getSelectedContextPaths();

        iSelectedItemsCount = this.getOwnerComponent().aSelectedItems.length;

        // Show Compare button if more than one selected
        bShowCompareButton = iSelectedItemsCount > 1;
        if (bShowCompareButton) {
          this._oCompareButton.setText("Compare (" + iSelectedItemsCount + ")");
        }
        this._oCompareButton.setEnabled(bShowCompareButton);

        // Enable Award button only when exactly one is selected
        bEnableAwardButton = iSelectedItemsCount === 1;
        this.byId("awardBtn").setEnabled(bEnableAwardButton);
      },
    });
  },
);
