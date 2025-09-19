const cds = require("@sap/cds");
describe("Testing CostCenter", () => {
  const { expect, test } = cds.test(__dirname + "/..");
  it("Create a new CostCenter", async () => {
    const CostCenter = "CC0011";
    const { data } = await test.POST("odata/v4/admin/addCostCenter", {
      CostCenter,
    });
    expect(data.CostCenter).to.equal(CostCenter);
  });
  it("Create a new CostCenter with invalid code (special characters)", async () => {
    const CostCenter = "CC@001"; // Invalid code with special character
    try {
      await test.POST("odata/v4/admin/addCostCenter", { CostCenter });
    } catch (error) {
      expect(error.message).to.include(
        '400 - Value "CC@001" is not in specified format "/^[a-zA-Z\\d]{1,}$/u"',
      );
    }
  });
  it("Create a new CostCenter with invalid length (greater than 10 characters)", async () => {
    const CostCenterCode = "111111111111111111"; // Length > 10
    try {
      await test.POST("odata/v4/admin/addCostCenter", {
        CostCenter: CostCenterCode,
      });
    } catch (error) {
      expect(error.message).to.include(
        "400 - Value 111111111111111111 is not a valid String(10)",
      ); // Type mismatch or validation failure
    }
  });
  it("Create a new CostCenter without mandatory code", async () => {
    try {
      await test.POST("odata/v4/admin/addCostCenter");
    } catch (error) {
      expect(error.message).to.include("Value is required"); // Type mismatch or validation failure related to the data type in a request
    }
  });
});
