sap.ui.define(
  ["sap/ui/core/UIComponent"],

  (UIComponent) => {
    "use strict";

    return UIComponent.extend("comparerfq.Component", {
      metadata: {
        manifest: "json",
        interfaces: ["sap.ui.core.IAsyncContentCreation"],
      },

      init: function () {
        UIComponent.prototype.init.apply(this, arguments);

        // Parse the current url and display the targets of the route that matches the hash
        this.getRouter().initialize();

        this.aSelectedItems = [];
      },
    });
  },
);
