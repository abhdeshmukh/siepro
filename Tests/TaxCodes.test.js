const cds = require("@sap/cds");

describe("Testing TaxCodes", () => {
  const { expect, test } = cds.test(__dirname + "/..");

  it("Create a new TaxCode", async () => {
    const { data } = await test.POST("odata/v4/admin/addTaxCodes", {
      TaxCode: "TC01",
      Type: "T",
    });

    expect(data.TaxCode).to.equal("TC01");
    expect(data.EUCode).to.be.equal(undefined);
  });

  it("Create a new TaxCode with invalid code", async () => {
    try {
      await test.POST("odata/v4/admin/addTaxCodes", {
        TaxCode: "TC01!",
        Type: "T",
      });
    } catch (error) {
      expect(error.message).to.include("is not in specified format");
    }
  });

  it("Create a new TaxCode without mandatory value Type", async () => {
    try {
      await test.POST("odata/v4/admin/addTaxCodes", {
        TaxCode: "TC01",
      });
    } catch (error) {
      expect(error.message).to.include("Value is required");
    }
  });
});
