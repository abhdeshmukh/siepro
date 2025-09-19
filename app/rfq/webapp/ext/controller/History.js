sap.ui.define(
  ["sap/m/MessageToast", "sap/ui/core/Fragment"],
  function (MessageToast, Fragment) {
    "use strict";

    return {
      History: function (oEvent) {
        this.oView = this.editFlow.getView(); // Ensure `editFlow` exists and is accessible

        if (!this._Historydialog) {
          Fragment.load({
            id: this.oView.getId(),
            name: "rfq.ext.controller.History", // Make sure this matches your actual fragment path
            controller: this,
          }).then(
            function (oDialog) {
              this._Historydialog = oDialog;
              this.oView.addDependent(this._Historydialog);
              this._Historydialog.open();
            }.bind(this),
          );
        } else {
          this._Historydialog.open();
        }
      },
      onCloseHistoryDialog: function () {
        this._Historydialog.close();
      },
    };
  },
);
