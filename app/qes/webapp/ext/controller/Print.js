sap.ui.define(
  [
    "sap/ui/core/Fragment",
    "sap/fe/core/PageController",
    "sap/ui/model/json/JSONModel",
    "sap/ui/core/HTML",
    "sap/m/MessageToast",
  ],
  function (Fragment, PageController, JSONModel, HTML, MessageToast) {
    "use strict";

    return {
      Printpress: function (oBindingContext, aSelectedContexts) {
        const selectedObject = aSelectedContexts.map((item) =>
          item.getObject(),
        );
        const QESNumber = selectedObject[0].QesNumber;
        const oView = this.getEditFlow().getView();

        const sIframePath = sap.ui.require.toUrl("qes/ext/print.html");

        this._oHTMLDialog = new sap.m.Dialog({
          title: "Print",
          contentWidth: "100%",
          contentHeight: "100%",
          stretch: true,
          resizable: true,
          draggable: true,

          // Print Button in Header
          subHeader: new sap.m.Bar({
            contentRight: [
              new sap.m.Button({
                id: "printButton",
                text: "Print",
                icon: "sap-icon://print",
                press: function () {
                  this.printIframeContent(); // Now correctly defined
                }.bind(this),
              }),
            ],
          }),

          // Embed the iframe and style it properly
          content: new sap.ui.core.HTML().setContent(
            [
              "<style>",
              "iframe {",
              "  width: 100%;",
              "  height: 100%;",
              "  border: none;",
              "  display: block;",
              "}",
              ".sapUiBody {",
              "  margin: 0;",
              "  padding: 0;",
              "  height: 100%;",
              "  display: block;",
              "}",
              "</style>",
              '<iframe id="printIframe" src="' +
                sIframePath +
                "?QESNumber=" +
                QESNumber +
                '"></iframe>',
            ].join(""),
          ),

          // Close Button
          endButton: new sap.m.Button({
            text: "Close",
            press: function () {
              this._oHTMLDialog.close();
              this._oHTMLDialog.destroy();
            }.bind(this),
          }),

          // Iframe load handling
          afterOpen: function () {
            const iframe = document.getElementById("printIframe");
            if (iframe) {
              iframe.onload = function () {
                console.log("Iframe loaded successfully.");
                // Optional: Enable print button or other logic
              };
            } else {
              console.error("Iframe element not found.");
            }
          }.bind(this),
        });

        // ✅ Define the print function outside iframe.onload
        this.printIframeContent = function () {
          const iframe = document.getElementById("printIframe");
          if (iframe && iframe.contentWindow) {
            const doc = iframe.contentWindow.document;
            iframe.contentWindow.focus();
            iframe.contentWindow.print();
          } else {
            sap.m.MessageToast.show("Print content not available.");
          }
        };

        oView.addDependent(this._oHTMLDialog);
        // Open the dialog
        this._oHTMLDialog.open();
      },
    };
  },
);
