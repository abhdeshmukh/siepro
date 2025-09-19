const { fs } = require("@sap/cds/lib/utils/cds-utils");
const { BlobServiceClient } = require("@azure/storage-blob");

async function uploadBlob(
  filePath,
  blobName,
  containerName,
  sasToken,
  storageAccountUrl,
) {
  const blobServiceClient = new BlobServiceClient(
    `${storageAccountUrl}/?${sasToken}`,
  );
  const containerClient = blobServiceClient.getContainerClient(containerName);
  const blockBlobClient = containerClient.getBlockBlobClient(blobName);
  const fileStream = fs.createReadStream(filePath);

  try {
    await blockBlobClient.uploadStream(fileStream);
    console.log(`Blob ${blobName} uploaded successfully!`);
  } catch (error) {
    console.error("Error uploading blob:", error);
  }
}

async function fileupload(req, res) {
  const filePath = req.file.path;
  const fileName = req.file.originalname;
  const PR_ID = req.body.ID;
  try {
    /* call upload blob
        •	Account Name: gbsappworkloadstorageacc
        •	Container Name: sieproqa
        •	Container URI: https://gbsappworkloadstorageacc.blob.core.windows.net/sieproqa
        •	SAS Token: sp=r&st=2025-05-02T10:17:41Z&se=2026-05-02T18:17:41Z&spr=https&sv=2024-11-04&sr=c&sig=pPoPxMwNoefsbrN9OZu%2FgLFzAPfSRzT%2BUiZSxbFodcw%3D
        •	BLOB SAS URL: https://gbsappworkloadstorageacc.blob.core.windows.net/sieproqa?sp=r&st=2025-05-02T10:17:41Z&se=2026-05-02T18:17:41Z&spr=https&sv=2024-11-04&sr=c&sig=pPoPxMwNoefsbrN9OZu%2FgLFzAPfSRzT%2BUiZSxbFodcw%3D
        •	Region: Central India
        */
    await uploadBlob(
      filePath,
      PR_ID + "_" + fileName,
      "sieproqa",
      "sp=r&st=2025-05-02T10:17:41Z&se=2026-05-02T18:17:41Z&spr=https&sv=2024-11-04&sr=c&sig=pPoPxMwNoefsbrN9OZu%2FgLFzAPfSRzT%2BUiZSxbFodcw%3D",
      "https://gbsappworkloadstorageacc.blob.core.windows.net",
    );
  } catch (error) {
    throw Error("Fatal error on file read");
  } finally {
    fs.rmSync("uploads", { recursive: true, force: true });
  }
}

module.exports = fileupload;
