sap.ui.define(
  ["sap/ui/core/Fragment", "sap/m/MessageToast", "sap/fe/core/PageController"],
  function (Fragment, MessageToast, PageController) {
    "use strict";

    function isSelectedSamePO(selectedObject) {
      const firstPONumber = selectedObject[0]?.PoNumber;
      let allSame = true;

      for (const obj of selectedObject) {
        if (obj.PoNumber !== firstPONumber) {
          allSame = false;
          break;
        }
      }
      // Show an error if not all PO numbers are the same
      if (!allSame) {
        return false;
      }
      return true;
    }
    return {
      ConfirmPO: function (oBindingContext, aSelectedContexts) {
        const selectedObject = aSelectedContexts.map((item) =>
          item.getObject(),
        );
        if (isSelectedSamePO(selectedObject)) {
          var oView = this.editFlow.getView();
          let that = this;
          this._selectedObject = selectedObject[0]; // one selection

          if (!this._oDialog) {
            Fragment.load({
              id: oView.getId(),
              name: "poconfirmation.ext.controller.Upload",
              controller: this,
            }).then(
              function (oDialog) {
                oView.addDependent(oDialog);
                this._oDialog = oDialog;

                // default radiobutton to full
                const oModel = this.editFlow.getView().getModel("backendModel");
                oModel.setProperty("/isPartialSelected", false);

                this._oDialog.open();
              }.bind(this),
            );
          } else {
            // Call setInitialState each time the dialog is opened
            this._oDialog.open();
          }
        } else {
          MessageToast.show("PO numbers must be the same!", {
            duration: 3000,
            width: "15em",
            my: "center center",
            at: "center center",
            class: "customErrorToast",
          });
        }
      },

      onAddEntry: function () {
        var oModel = this.editFlow.getView().getModel("backendModel");
        var aData = oModel.getProperty("/tableData") || [];

        // New empty row
        var oNewEntry = {
          Quantity: "",
          DeliveryDateCategory: "",
          ConfirmationCategory: "",
          CreationDate: "",
          DeliveryDate: "",
          Reference: "",
          PONumber: "",
          POItemNumber: "",
        };

        // Push new entry to tableData
        aData.push(oNewEntry);
        oModel.setProperty("/tableData", aData);
      },

      onDeleteEntry: function (oEvent) {
        var oModel = this.editFlow.getView().getModel("backendModel");
        var aData = oModel.getProperty("/tableData");

        // Get the selected row context
        var oItem = oEvent.getSource().getParent();
        var oBindingContext = oItem.getBindingContext("backendModel");
        var sPath = oBindingContext.getPath();
        var iIndex = parseInt(sPath.split("/").pop(), 10);

        // Remove the row and update the model
        aData.splice(iIndex, 1);
        oModel.setProperty("/tableData", aData);
      },

      onCancel: function () {
        var oDialog = this.byId("uploadDialog");
        if (oDialog) {
          oDialog.close();
          MessageToast.show("Changes have been discarded.");
        } else {
          console.error("Dialog instance not found.");
        }
      },
      onInit: function () {
        var oDate = new Date();
        var formattedDate = oDate.toISOString().split("T")[0];

        this.getView().getModel().setProperty("/currentDate", formattedDate);
        this.getView().byId("PoNumber").setValue(String);

        this.getView().byId("creationDate").setValue(formattedDate);
        this.getView().byId("deliveryDate").setValue(formattedDate);
      },

      onTypeSelect: function (oEvent) {
        const sSelectedKey = oEvent
          .getSource()
          .getSelectedButton()
          .getCustomData()[0]
          .getValue();
        const oModel = this.editFlow.getView().getModel("backendModel");

        // Update the visibility based on the selection
        if (sSelectedKey === "partial") {
          oModel.setProperty("/isPartialSelected", true); // Show table, hide form fields
        } else {
          oModel.setProperty("/isPartialSelected", false); // Show form fields, hide table
        }
      },

      onConfirmPO: async function () {
        const oSelectedObject = this._selectedObject;
        const sSelectedObjectPONumber = oSelectedObject.PoNumber;
        const sSelectedObjectVenderId = oSelectedObject.VendorIdId;
        const buyerEmailId = oSelectedObject.Buyer;

        const oView = this.editFlow.getView();
        const sConfirmationCategory = oView
          .byId("confirmationCategory")
          .getSelectedKey();

        const sPOItemNumber = oView.byId("poItemNumber").getValue();
        const sQuantity = oView.byId("quantity").getValue();
        const sDeliveryDate = oView.byId("deliveryDate").getDateValue();
        const sReference = oView.byId("reference").getValue();
        var sRemark = oView.byId("remark").getValue();

        if (!sConfirmationCategory || !sReference) {
          MessageToast.show("Please fill all required fields.");
          return;
        }

        let sSubjectText = "";
        switch (sConfirmationCategory) {
          case "AB":
            sSubjectText = "PO Aknowledged";
            break;
          case "LA":
            sSubjectText = "PO Shipped";
            break;
          case "ZB":
            sSubjectText = "PO Deviation Acknowledged";
            break;
          default:
            sSubjectText = "";
        }

        const oEmailPayload = {
          to: buyerEmailId,
          subject: sSubjectText,
          text: sSelectedObjectPONumber,
          description: sRemark,
          quantity: sQuantity,
          vendor: sSelectedObjectVenderId,
          deliveryDate: sDeliveryDate,
          poItemNumber: sPOItemNumber,
          category: sConfirmationCategory,
        };

        try {
          const response = await fetch("/odata/v4/po-confirmation/sendEmail", {
            method: "POST",
            headers: {
              "Content-Type": "application/json",
            },
            body: JSON.stringify(oEmailPayload),
          });
          if (!response.ok) {
            // Try to parse the error message from the server
            let errorMessage = "Failed to send email.";
            try {
              const errorData = await response.json();
              errorMessage = errorData.message || errorMessage;
            } catch (e) {
              // If response isn't JSON, fall back to default error message
            }
            MessageToast.show(`Error: ${errorMessage}`);
          } else {
            MessageToast.show("PO Confirmed Successfully! Mail Sent!");
          }
          this._oDialog.close();
        } catch (error) {
          console.error("Error in onConfirmPO:", error);
          MessageToast.show("An error occurred while confirming the PO.");
        }

        var oFileUploader = oView.byId("fileUploader");

        this._oDialog.close();
        const fileUploader = document.getElementById(
          oFileUploader.getId() + "-fu",
        );
        const fileToSend = fileUploader?.files[0];
        if (fileToSend) {
          var req = fetch("/fileUploader", {
            method: "POST",
            headers: {
              "Content-Type": fileToSend.type, // e.g., 'application/pdf' or 'image/jpeg'
            },
            body: fileToSend,
          });

          req.then(
            function (res) {
              if (res.ok) {
                MessageToast.show("file sent successfully");
              } else {
                MessageToast.show("error on file send");
              }
            },
            function (error) {
              console.error("failed to make post request");
            },
          );
        }
      },
    };
  },
);
