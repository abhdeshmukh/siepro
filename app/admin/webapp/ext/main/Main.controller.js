/* eslint-disable no-console */
sap.ui.define(
  [
    "sap/fe/core/PageController",
    "sap/m/MessageToast",
    "admin/ext/config/Config",
    "sap/ui/core/Fragment",
  ],
  function (PageController, MessageToast, Config, Fragment) {
    "use strict";

    return PageController.extend("admin.ext.main.Main", {
      /**
       * Called when a controller is instantiated and its View controls (if available) are already created.
       * Can be used to modify the View before it is displayed, to bind event handlers and do other one-time initialization.
       * @memberOf admin.ext.main.Main
       */

      onInit: async function () {
        this.oView = this.getView();
        PageController.prototype.onInit.apply(this, arguments); // needs to be called to properly initialize the page controller
      },
      /**
       * Similar to onAfterRendering, but this hook is invoked before the controller's View is re-rendered
       * (NOT before the first rendering! onInit() is used for that one!).
       * @memberOf admin.ext.main.Main
       */
      //  onBeforeRendering: function() {
      //
      //  },

      /**
       * Called when the View has been rendered (so its HTML is part of the document). Post-rendering manipulations of the HTML could be done here.
       * This hook is the same one that SAPUI5 controls get after being rendered.
       * @memberOf admin.ext.main.Main
       */
      //  onAfterRendering: function() {
      //
      //  },

      /**
       * Called when the Controller is destroyed. Use this one to free resources and finalize activities.
       * @memberOf admin.ext.main.Main
       */
      //  onExit: function() {
      //
      //  }

      onIFAButtonPress: function () {
        // Check if the fragment is already loaded
        if (!this._oEditSupplierDialog) {
          Fragment.load({
            id: this.oView.getId(),
            name: "admin.ext.editIFAsupplier.editsupplierifa", // Update with the actual path of your fragment
            controller: this,
          }).then(
            function (oDialog) {
              this._oEditSupplierDialog = oDialog;
              this.oView.addDependent(this._oEditSupplierDialog);
              this._oEditSupplierDialog.open();
            }.bind(this),
          );
        } else {
          this._oEditSupplierDialog.open();
        }
      },

      onSelectionChange: function () {
        const oTable = this.oView.byId("idUserInfoTable");
        const aSelectedContexts = oTable.getSelectedContexts();

        let isSupplier = false; // Default to false

        if (aSelectedContexts.length > 0) {
          const oSelectedData = aSelectedContexts[0].getObject();

          // Check if 'toUserBusinessRoles' exists and has entries
          if (
            oSelectedData.toUserBusinessRoles &&
            oSelectedData.toUserBusinessRoles.length > 0
          ) {
            // Check if any role has 'BusinessRole' equal to 'Supplier'
            isSupplier = oSelectedData.toUserBusinessRoles.some(
              (role) => role.BusinessRole === "Supplier",
            );
          }
        }

        // Enable or disable the button based on the condition
        this.oView
          .byId(
            "admin::UserInfoMain--idUserInfoTable-content::CustomAction::EditIFAAction",
          )
          .setEnabled(isSupplier);
      },

      onCancel: function () {
        // Retrieve the dialog instance
        var oDialog = this.byId("EditIFAdialog");

        // Check if the dialog exists
        if (oDialog) {
          // Close the dialog
          oDialog.close();
          // Show a message for confirmation (optional)
          MessageToast.show("Changes have been discarded.");
        } else {
          console.error("Dialog instance not found.");
        }
      },

      onSave: function () {
        var oDialog = this.byId("EditIFAdialog");
        const oModel = this.getOwnerComponent().getModel();
        const sServiceUrl = oModel.sServiceUrl; // Base service URL

        const oTable = this.oView.byId("idUserInfoTable");
        const aSelectedContexts = oTable.getSelectedContexts();
        const oSelectedData = aSelectedContexts[0].getObject();
        const oContext = aSelectedContexts[0]; // Use the first selected context
        const sPath = oContext.getPath(); // Path to the UserInfo entity

        const sActionUrl = `${sServiceUrl}${sPath}/toUserPoNotification`;

        // Payload for the action parameter
        const oPayload = {
          CompanyCode: this.oView.byId("inputPurchasingGroup").getValue(),
          PurchaseOrganization: this.oView
            .byId("inputPurchasingOrg")
            .getValue(),
          IsEnableDelivery: this.oView.byId("chkDeliveryOverdue").getSelected(),
          IsEnableConfirmation: this.oView
            .byId("chkMissingOrderConfirmation")
            .getSelected(),
          IsEnableConfirmOverDue: this.oView
            .byId("chkMissingOrderOverdue")
            .getSelected(),
          IsEnableDeliverOverDue: this.oView
            .byId("chkDeliveryReminder")
            .getSelected(),
          SendDeliveryFrequency: this._getSelectedFrequency("Delivery"), // Custom method for radio button
          SendConfirmationFrequency: this._getSelectedFrequency("Confirmation"), // Custom method for radio button
          DeliveryReminderFirst: parseInt(
            this.oView.byId("inputFirstReminder").getValue(),
            10,
          ),
          DeliveryReminderSecond: parseInt(
            this.oView.byId("inputSecondReminder").getValue(),
            10,
          ),
          ConfirmaReminder: parseInt(
            this.oView.byId("inputDaysAfterRelease1").getValue(),
            10,
          ),
          ConfirmOverDueReminder: parseInt(
            this.oView.byId("inputDaysAfterRelease2").getValue(),
            10,
          ),
          PlantCode: this.oView.byId("inputPlant").getValue(),
          GID: oSelectedData.GID,
        };

        // Fetch POST call to execute the action
        fetch(sActionUrl, {
          method: "PATCH",
          headers: {
            "Content-Type": "application/json", // JSON content type for OData
          },
          body: JSON.stringify(oPayload), // Convert payload to JSON string
        })
          .then((response) => {
            if (!response.ok) {
              throw new Error(
                "Network response was not ok " + response.statusText,
              );
            }
            return response.json();
          })
          .then((oData) => {
            sap.m.MessageToast.show("Supplier Data updated successfully");
            oDialog.close();
          })
          .catch((error) => {
            sap.m.MessageBox.error(
              "Failed to execute action: " + error.message,
            );
            console.error("Error Details:", error);
          });
      },

      _getSelectedFrequency: function (type) {
        // Helper function to get the selected radio button value for frequency
        const oRadioGroup =
          type === "Delivery"
            ? this.oView.byId("Radiogrp1")
            : this.oView.byId("Radiogrp2");
        const iSelectedIndex = oRadioGroup.getSelectedIndex();
        return iSelectedIndex === 0 ? "Daily" : "Weekly"; // Assuming two options: Daily (index 0) and Weekly (index 1)
      },

      onAddUploadUserButtonPress: async function (event, sEntitySet) {
        await this.uploadUserData(sEntitySet);
      },

      onUploadButtonPress: async function (event, sEntitySet) {
        await this.uploadExcelData(sEntitySet);
      },

      createComponent: async function () {
        this.editFlow.getView().setBusyIndicatorDelay(0);
        this.editFlow.getView().setBusy(true);
        return await this.editFlow
          .getView()
          .getController()
          .getAppComponent()
          .createComponent({
            usage: "spreadsheetImporter",
            async: true,
            componentData: {
              context: this,
              batchSize: 500,
              strict: true,
              showBackendErrorMessages: true,
            },
          });
      },

      //Uploading userdata
      uploadUserData: async function (sEntitySet) {
        const { spreadSheetImportOptions, uniqueKeys } =
          Config.spreadSheetConfig()[sEntitySet];

        this.spreadsheetUserUploadData = await this.createComponent();

        this.spreadsheetUserUploadData.attachPreFileProcessing((event) => {
          this.attachPreFileProcessing(event);
        });

        this.spreadsheetUserUploadData.attachUploadButtonPress(
          async (event) => {
            try {
              const oModel = this.editFlow.getView().getModel();

              const getExistingRecord = await oModel
                ?.bindContext(`/${sEntitySet}`)
                .requestObject();
              const existingRecords = getExistingRecord?.value;
              const dataToUpload = event.getParameter("payload");

              dataToUpload.forEach((item) =>
                filterExcelUploadOnlyFields(item, "ExcelFileUploadFields_"),
              );
              if (existingRecords?.length) {
                //If existing record available will do custom import and skip the import functionality from spreadsheet import
                event.preventDefault();

                const enityRecordMap = new Map();
                for (const record of existingRecords) {
                  enityRecordMap.set(record?.GID, record);
                }
                //data from excel

                // Prepare batch PATCH & POST requests
                const sBatchGroupId = "batchGroup";
                const oListBinding = oModel.bindList(
                  `/${sEntitySet}`,
                  undefined,
                  [],
                  [],
                  { $$updateGroupId: sBatchGroupId },
                );
                const batchChanges = [];
                for (const entity of dataToUpload) {
                  const uniqueUserID = entity.GID;
                  uniqueKeys.push("IsActiveEntity");
                  const keyFilter = uniqueKeys
                    .map((key) => {
                      const value = entity[key];
                      return `${key}=${value !== undefined && value !== null ? `'${value}'` : true}`;
                    })
                    .join(",");

                  const encodedKeyFilter = encodeURIComponent(keyFilter);

                  // Bind context to the entity for patch update
                  const context = oModel.bindContext(
                    `/${sEntitySet}(${encodedKeyFilter})`,
                    undefined,
                    { $$updateGroupId: sBatchGroupId },
                  );

                  if (enityRecordMap.has(uniqueUserID)) {
                    Object.keys(entity).forEach(async (prop) => {
                      context
                        .getBoundContext()
                        .setProperty(
                          `${context.getPath()}/${prop}`,
                          entity[prop],
                          sBatchGroupId,
                        );
                    });

                    // Add the patch request to batch
                    batchChanges.push({
                      requestUri: `${sEntitySet}(${encodedKeyFilter})`,
                      method: "PATCH",
                      data: entity, // The data you want to update
                    });
                  } else {
                    // Create using `bindList().create()` (POST)
                    await oListBinding.create(entity);
                  }
                }

                const fnSuccess = function () {
                  this.getModel().refresh();
                  MessageToast.show("Data uploaded Successfully");
                }.bind(this);

                const fnError = function (oError) {
                  MessageToast.show("Error:", oError?.message);
                };

                // Submit batch PATCH & POST requests
                if (oModel.hasPendingChanges(sBatchGroupId)) {
                  await oModel
                    .submitBatch(sBatchGroupId)
                    .then(fnSuccess, fnError);
                }
              }
            } catch (error) {
              MessageToast.show("Error: " + error?.message, {
                title: "Error",
              });
            }
          },
        );
        await this.spreadsheetUserUploadData.openSpreadsheetUploadDialog(
          spreadSheetImportOptions,
        );
        this.editFlow.getView().setBusy(false);
      },

      //Gnereal upload functionality
      uploadExcelData: async function (sEntitySet) {
        const { spreadSheetImportOptions, uniqueKeys } =
          Config.spreadSheetConfig()[sEntitySet];

        this.spreadsheetUploadData = await this.createComponent();

        this.spreadsheetUploadData.attachPreFileProcessing((event) => {
          this.attachPreFileProcessing(event);
        });

        this.spreadsheetUploadData.attachUploadButtonPress(async (event) => {
          try {
            const oModel = this.editFlow.getView().getModel();

            const getExistingRecord = await oModel
              ?.bindContext(`/${sEntitySet}`)
              .requestObject();
            const existingRecords = getExistingRecord?.value;
            const dataToUpload = event.getParameter("payload");
            if (existingRecords?.length) {
              //If existing record available will do custom import and skip the import functionality from spreadsheet import
              event.preventDefault();

              const enityRecordMap = new Map();
              for (const record of existingRecords) {
                const keyInMap = generateCompositeKey(record, uniqueKeys);
                enityRecordMap.set(keyInMap, record);
              }
              //data from excel

              // Prepare batch PATCH & POST requests
              const sBatchGroupId = "batchGroup";
              const oListBinding = oModel.bindList(
                `/${sEntitySet}`,
                undefined,
                [],
                [],
                { $$updateGroupId: sBatchGroupId },
              );
              const batchChanges = [];
              for (const entity of dataToUpload) {
                const entityKeyStr = generateCompositeKey(entity, uniqueKeys);
                const keyFilter = uniqueKeys
                  .map((key) => `${key}='${entity[key]}'`)
                  .join(",");

                const encodedKeyFilter = encodeURIComponent(keyFilter);

                // Bind context to the entity for patch update
                const context = oModel.bindContext(
                  `/${sEntitySet}(${encodedKeyFilter})`,
                  undefined,
                  { $$updateGroupId: sBatchGroupId },
                );

                if (enityRecordMap.has(entityKeyStr)) {
                  Object.keys(entity).forEach(async (prop) => {
                    context
                      .getBoundContext()
                      .setProperty(
                        `${context.getPath()}/${prop}`,
                        entity[prop],
                        sBatchGroupId,
                      );
                  });

                  // Add the patch request to batch
                  batchChanges.push({
                    requestUri: `${sEntitySet}(${encodedKeyFilter})`,
                    method: "PATCH",
                    data: entity, // The data you want to update
                  });
                } else {
                  // Create using `bindList().create()` (POST)
                  await oListBinding.create(entity);
                }
              }

              const fnSuccess = function () {
                this.getModel().refresh();
                MessageToast.show("Data uploaded Successfully");
              }.bind(this);

              const fnError = function (oError) {
                MessageToast.show("Error:", oError?.message);
              };

              // Submit batch PATCH & POST requests
              if (oModel.hasPendingChanges(sBatchGroupId)) {
                await oModel
                  .submitBatch(sBatchGroupId)
                  .then(fnSuccess, fnError);
              }
            }
          } catch (error) {
            MessageToast.show("Error: " + error?.message, {
              title: "Error",
            });
          }
        });
        await this.spreadsheetUploadData.openSpreadsheetUploadDialog(
          spreadSheetImportOptions,
        );
        this.editFlow.getView().setBusy(false);
      },

      /*event to execute custom logic before processing the spreadsheet file starts*/

      attachPreFileProcessing: (event) => {
        // example
        const file = event.getParameter("file");
        if (!file.name.endsWith(".xlsx")) {
          // prevent processing of file
          event.preventDefault();
          // show custom ui5 error message
          MessageToast.show("File with .xlsx extension is allowed", {
            type: "Error",
          });
        }
      },
    });

    function generateCompositeKey(record, uniqueKeys) {
      let compositeKey = "";
      // Loop through each key in the uniqueKeys array
      for (let i = 0; i < uniqueKeys.length; i++) {
        const key = uniqueKeys[i];
        if (i > 0) {
          compositeKey += "-"; // Add a separator for all keys except the first
        }
        compositeKey += record[key]; // Append the value of the key
      }
      return compositeKey; // Return the composite key
    }

    function filterExcelUploadOnlyFields(inputObject, filterField) {
      // Create an object to hold the filtered fields
      const fieldsToMap = {
        BusinessRoles: { toUserBusinessRoles: "BusinessRole" },
        Plants: { toPlants: "Plant" },
        CompanyCodes: { toCompanies: "CompanyCode" },
        PurchaseOrganizations: { toPurchaseOrgs: "PurchaseOrg" },
        EsnData: { toEsnData: "Esn" },
      };

      // Loop through the input object and check for keys starting with 'toExcelUploadOnly_'
      for (const key in inputObject) {
        if (
          Object.prototype.hasOwnProperty.call(inputObject, key) &&
          key.startsWith(filterField)
        ) {
          // const [key, value] = Object.entries(inputObject);
          const mappedKey = key.split("_")[1];
          const entries = Object.entries(fieldsToMap[mappedKey]);

          const [mapKeyParent, mapValue] = entries[0];

          // Split the string into an array of items
          const items = inputObject[key].split(";");

          // Create the array of objects with the specified property
          const mappedItems = items.map((item) => {
            const obj = {};
            obj[mapValue] = item;
            return obj;
          });
          delete inputObject[key];

          inputObject[mapKeyParent] = mappedItems;
        }
        inputObject["IsActiveEntity"] = true;
      }

      return inputObject;
    }
  },
);
