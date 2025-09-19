sap.ui.define(
  [
    "sap/m/MessageToast",
    "sap/ui/core/Fragment",
    "sap/fe/core/PageController",
    "sap/ui/model/json/JSONModel",
  ],
  function (MessageToast, Fragment, PageController, JSONModel) {
    "use strict";

    return {
      onNegotiation: function (oBindingContext, aSelectedContexts) {
        const oView = this.getEditFlow().getView();
        const sServiceUrl = oView.getModel().sServiceUrl;
        const selectedObjects = aSelectedContexts.map((item) =>
          item.getObject(),
        );
        const mainQuotationID = selectedObjects[0]?.ID;

        const sQuotationUrl = sServiceUrl + "/SupplierQuotation";
        const sQuotationItemsUrl = sServiceUrl + "/QuotationItem";

        const oLocalModel = new sap.ui.model.json.JSONModel({
          selectedObjects: selectedObjects,
          quotation: [],
          quotationItems: [],
          quotationWithItems: [],
          isQuotationTableVisible: false,
        });

        // Step 1: Fetch SupplierQuotation using fetch
        fetch(sQuotationUrl)
          .then((response) => {
            if (!response.ok)
              throw new Error("Failed to fetch SupplierQuotation");
            return response.json();
          })
          .then((oData) => {
            const allQuotations = oData?.value || [];
            const matchedQuotation = allQuotations.filter(
              (q) => q.toSupplierQuotation_ID === mainQuotationID,
            );

            if (!matchedQuotation || matchedQuotation.length === 0) {
              sap.m.MessageToast.show("Matching SupplierQuotation not found.");
              return;
            }

            const rfqItemIDs = matchedQuotation
              .map((q) => q.RFQItem)
              .filter((id) => !!id);
            if (!rfqItemIDs || rfqItemIDs.length === 0) {
              sap.m.MessageToast.show(
                "No RFQItem found in the selected quotation.",
              );
              return;
            }

            const matchedQuotationWithRowNumber = matchedQuotation.map(
              (q, index) => ({
                rowNumber: index + 1,
                ...q,
              }),
            );

            // Step 2: Fetch QuotationItems using fetch
            return fetch(sQuotationItemsUrl)
              .then((response) => {
                if (!response.ok)
                  throw new Error("Failed to fetch QuotationItems");
                return response.json();
              })
              .then((data) => {
                const allItems = data?.value || [];
                const filteredItems = allItems.filter((item) =>
                  rfqItemIDs.includes(item.toRFQItem_ID),
                );

                // Update local model
                const modelData = oLocalModel.getData();
                modelData.quotation = matchedQuotationWithRowNumber;
                modelData.quotationItems = filteredItems;

                const combinedArray = filteredItems.map((item, index) => {
                  const relatedQuotation = matchedQuotation.find(
                    (q) => q.RFQItem === item.toRFQItem_ID,
                  );
                  return {
                    rowNumber: index + 1,
                    ...relatedQuotation,
                    ...item,
                  };
                });

                oLocalModel.setData({
                  ...modelData,
                  quotationWithItems: combinedArray,
                });

                oView.setModel(oLocalModel, "local");

                // Load or open dialog
                if (!this._Historydialog) {
                  Fragment.load({
                    id: oView.getId(),
                    name: "rfq.ext.controller.Negotiation",
                    controller: this,
                  }).then(
                    function (oDialog) {
                      this._Historydialog = oDialog;
                      oView.addDependent(this._Historydialog);
                      this._Historydialog.open();
                    }.bind(this),
                  );
                } else {
                  this._Historydialog.open();
                }
              });
          })
          .catch((error) => {
            console.error(error);
            sap.m.MessageToast.show(error.message);
          });
      },

      onValueHelpRequest: function () {
        this.oView = this.editFlow.getView();

        if (!this._supplierQuotationDialog) {
          Fragment.load({
            id: this.oView.getId(),
            name: "rfq.ext.controller.Valuehelp",
            controller: this,
          }).then(
            function (oDialog) {
              this._supplierQuotationDialog = oDialog;
              this.oView.addDependent(this._supplierQuotationDialog);
              this._supplierQuotationDialog.open();
            }.bind(this),
          );
        } else {
          this._supplierQuotationDialog.open();
        }
      },

      onSupplierQuotationSelect: function (oEvent) {
        const oSelectedItem = oEvent.getParameter("listItem");
        if (!oSelectedItem) {
          MessageToast.show("Please select a supplier quotation.");
          return;
        }

        const oContext = oSelectedItem.getBindingContext("local");
        const sSelectedID = oContext.getProperty("ID");
        const sSupplier = oContext.getProperty("Supplier");
        const toRFQItem = oContext.getProperty("RFQItem");

        const oInput = this.byId("supplierQuotationInput");
        if (oInput) {
          oInput.setValue(`${toRFQItem} - ${sSupplier}`);
        }

        this._supplierQuotationDialog.close();
        const oFilter = new sap.ui.model.Filter(
          "RFQItem",
          sap.ui.model.FilterOperator.EQ,
          toRFQItem,
        );

        const oQuotationTable = this.byId("quotationItemTable");
        const oBinding = oQuotationTable.getBinding("items");
        if (oBinding) {
          oBinding.filter([]); // Clear existing filters
          oBinding.filter([oFilter]); // Apply new filter
          oBinding.refresh(); // Force refresh of binding
        }

        const oLocalModel =
          this.editFlow.getView().getModel("local") ||
          this.getView().getModel("local");
        if (oLocalModel) {
          oLocalModel.setProperty(
            "/selectedQuotationItem",
            oContext.getObject(),
          );
          oLocalModel.setProperty("/isQuotationTableVisible", true);
          oLocalModel.refresh(true);
        }
      },

      onSendNegotiation: async function (oEvent) {
        const oButton = oEvent.getSource();
        const oView = oButton.getParent().getParent();

        const oLocalModel = oView.getModel("local");
        if (!oLocalModel) {
          sap.m.MessageToast.show("Negotiation data not available.");
          return;
        }

        const selectedItem = oLocalModel.getProperty("/selectedQuotationItem");
        if (!selectedItem) {
          sap.m.MessageToast.show("No quotation item selected.");
          return;
        }
        const uuidRegex =
          /^[0-9a-f]{8}-[0-9a-f]{4}-[1-5][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i;
        if (!uuidRegex.test(selectedItem.ID)) {
          console.error("Invalid UUID for negotiationItemId:", selectedItem.ID);
          sap.m.MessageBox.error(
            `Invalid negotiationItemId:\n${selectedItem.ID}`,
          );
          return;
        }

        try {
          console.log("Item data before sending:", selectedItem);

          const payload = {
            negotiationItemId: selectedItem.ID,
            finalPrice: selectedItem.FinalPrice ?? 0,
            buyerCounterOffer: selectedItem.BuyerCounterOffer ?? 0,
            buyerRemarks: selectedItem.BuyerRemarks ?? "",
            finalPaymentTerms: selectedItem.FinalPaymentTerms ?? "",
            finalPackingCharge: selectedItem.FinalPackingCharge ?? 0,
            finalFreightCharge: selectedItem.FinalFreightCharge ?? 0,
            negotiationStatus: selectedItem.NegotiationStatus ?? "Pending",
          };

          console.log("Sending payload:", payload);

          const response = await fetch("/odata/v4/rfq/sendNegotiation", {
            method: "POST",
            headers: {
              "Content-Type": "application/json",
            },
            body: JSON.stringify(payload),
          });

          if (!response.ok) {
            const errorText = await response.text();
            throw new Error(
              `Failed to send item ${selectedItem.ID}: ${errorText}`,
            );
          }

          sap.m.MessageToast.show("Negotiation sent successfully.");
        } catch (error) {
          console.error("Send negotiation failed:", error);
          sap.m.MessageBox.error(
            "Failed to send negotiation. Check console for details.",
          );
        }
      },

      onValueHelpDialogClose: function () {
        if (this._supplierQuotationDialog) {
          this._supplierQuotationDialog.close();
        }

        const oInput = this.byId("supplierQuotationInput");
        if (oInput) {
          oInput.setValue("");
        }

        // Hide the VBox that contains the table + headers

        const oLocalModel = this.editFlow.getView().getModel("local");
        if (oLocalModel) {
          oLocalModel.setProperty("/quotationWithItems", []);
          oLocalModel.setProperty("/isQuotationTableVisible", false);
          oLocalModel.refresh(true);
        }
        // // Optionally unbind
        // const oTable = this.byId("quotationItemTable");
        // if (oTable) {
        //     oTable.unbindItems();
        // }

        this._selectedQuotationID = null;
      },

      onCloseValueHelpDialog: function () {
        this._supplierQuotationDialog.close();
      },

      onCloseHistoryDialog: function () {
        if (this._Historydialog) {
          this._Historydialog.close();
        }

        // 🔄 Refresh the table binding
        const oTable = this.byId("quotationItemTable");
        if (oTable) {
          const oBinding = oTable.getBinding("items");
          if (oBinding) {
            oBinding.refresh(); // Reloads data from the backend or model
          }
        }
      },
    };
  },
);
