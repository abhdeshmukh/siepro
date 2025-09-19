sap.ui.define(
  [
    "sap/m/MessageToast",
    "sap/m/MessageBox",
    "sap/m/upload/UploadSet",
    "sap/m/upload/UploadSetItem",
  ],
  function (MessageToast, MessageBox, UploadSet, UploadSetItem) {
    "use strict";

    return {
      onUploadComplete: function () {
        MessageToast.show("Upload completed successfully.");
      },

      onBeforeUploadStarts: function (oEvent) {
        const oItem = oEvent.getParameter("item");
        if (!oItem) {
          return;
        }
      },

      onMultiUploadSubmit: function () {
        const oUploadSet = this.byId("idMultiUploader");

        if (!oUploadSet) {
          MessageBox.error("UploadSet control not found.");
          return;
        }

        const aFiles = oUploadSet.getIncompleteItems();

        if (!aFiles || aFiles.length === 0) {
          MessageBox.error("No files to upload.");
          return;
        }

        aFiles.forEach((oItem) => {
          const oFile = oItem.getFileObject();
          if (oFile) {
            oUploadSet.setUploadUrl(
              "/odata/v4/PurchaseRequestService/Attachments",
            );
            oUploadSet.upload();
            MessageToast.show("Upload started.");
          } else {
            MessageBox.error("File object not available on item:", oItem);
          }
        });
      },
      handleMessagePopoverPress: function () {
        MessageToast.show("Message popover pressed.");
      },
    };
  },
);
