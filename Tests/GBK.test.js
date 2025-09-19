const cds = require("@sap/cds");

describe("Testing GBK", () => {
  const { expect, test } = cds.test(__dirname + "/..");

  it("Create a new GBK", async () => {
    const { data } = await test.POST("odata/v4/admin/addGBK", {
      GBKCode: "GC01",
    });

    expect(data.GBKCode).to.be.equal("GC01");
  });

  it("Create a new GBK with invalid code", async () => {
    try {
      await test.POST("odata/v4/admin/addGBK", {
        GBKCode: "GC01!",
      });
    } catch (error) {
      expect(error.message).to.include("is not in specified format");
    }
  });

  it("Create a new GBK without mandatory value Type", async () => {
    try {
      await test.POST("odata/v4/admin/addGBK", {});
    } catch (error) {
      expect(error.message).to.include("Value is required");
    }
  });
});
