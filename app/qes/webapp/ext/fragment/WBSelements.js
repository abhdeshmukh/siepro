sap.ui.define(
  [
    "sap/ui/core/mvc/Controller",
    "sap/ui/model/json/JSONModel",
    "sap/m/MessageToast",
  ],
  function (Controller, JSONModel, MessageToast) {
    "use strict";

    return {
      onInit: function () {},

      onTemplateChange: async function (oEvent) {
        const sKey = oEvent.getSource().getSelectedKey();
        const iRowCount = sKey === "TMP002" ? 5 : 1;

        const oView = this.editFlow.getView();
        const oTable = oView
          .findAggregatedObjects(true)
          .find(
            (control) =>
              control.isA("sap.m.Table") &&
              control.getId().includes("wbsTable"),
          );

        const oBinding = oTable.getBinding("items");
        const aContexts = oBinding.getCurrentContexts();

        // Remove existing rows
        for (const oContext of aContexts) {
          try {
            await oContext.delete();
          } catch (err) {
            console.error("Failed to delete row:", err);
          }
        }

        // Add new rows
        for (let i = 0; i < iRowCount; i++) {
          oBinding.create({
            WBSId: "",
            AmountQEC: "",
            AmountConsumed: "",
            ManualAdjustment: "",
            ConsideredCost: "",
            CumulativeCost: "",
          });
        }
      },
    };
  },
);
