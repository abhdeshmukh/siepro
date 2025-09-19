const cds = require("@sap/cds");

describe("Testing DocumentTypes", () => {
  const { expect, test } = cds.test(__dirname + "/..");

  it("Create a new Document Type", async () => {
    const { data } = await test.POST("odata/v4/admin/addDocumentTypes", {
      DocumentType: "DT01",
    });

    expect(data.DocumentType).to.be.equal("DT01");
    expect(data.Description).to.be.equal(undefined);
  });

  it("Create a new Document Type with invalid code", async () => {
    try {
      await test.POST("odata/v4/admin/addDocumentTypes", {
        DocumentType: "DP01!",
      });
    } catch (error) {
      expect(error.message).to.include("is not in specified format");
    }
  });

  it("Create a new Document Type without mandatory value Type", async () => {
    try {
      await test.POST("odata/v4/admin/addDocumentTypes", {
        Description: "No mandatory value",
      });
    } catch (error) {
      expect(error.message).to.include("Value is required");
    }
  });
});
