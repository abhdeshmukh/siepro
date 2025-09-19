const cds = require("@sap/cds");

describe("Testing ServiceMaterials", () => {
  const { expect, test } = cds.test(__dirname + "/..");

  it("Create a new Service Materials", async () => {
    const { data } = await test.POST("odata/v4/admin/addServiceMaterials", {
      MaterialGroup: "MG01",
      ServiceNo: "NO1",
      Category: "CAT1",
    });

    expect(data.MaterialGroup).to.be.equal("MG01");
    expect(data.ServiceNo).to.be.equal("NO1");
    expect(data.Category).to.be.equal("CAT1");
  });

  it("Create a new Service Materials with invalid code", async () => {
    try {
      await test.POST("odata/v4/admin/addServiceMaterials", {
        MaterialGroup: "MG01!",
        ServiceNo: "NO1",
        Category: "CAT1",
      });
    } catch (error) {
      expect(error.message).to.include("is not in specified format");
    }
  });

  it("Create a new Service Materials without mandatory value Type", async () => {
    try {
      await test.POST("odata/v4/admin/addServiceMaterials", {
        MaterialGroup: "MG01",
        ServiceNo: "NO1",
        CategoryDescription: "no category",
      });
    } catch (error) {
      expect(error.message).to.include("Value is required");
    }
  });
});
