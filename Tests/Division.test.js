const cds = require("@sap/cds");
describe("Testing PurchaseOrganizations", () => {
  const { expect, test } = cds.test(__dirname + "/..");
  it("Create a new Division", async () => {
    const PurchaseOrg = "DIV001";
    const Threshold = 1000;
    const { data } = await test.POST("odata/v4/admin/addDivision", {
      PurchaseOrg,
      Threshold,
    });
    expect(data.PurchaseOrg).to.equal(PurchaseOrg);
    expect(data.Threshold).to.equal(Threshold);
  });
  it("Create a new Division with invalid code (special characters)", async () => {
    const PurchaseOrg = "DIV@001"; // Invalid code with special character
    try {
      await test.POST("odata/v4/admin/addDivision", {
        PurchaseOrg,
        Threshold: 1000,
      });
    } catch (error) {
      expect(error.message).to.include(
        'Value "DIV@001" is not in specified format "/^[a-zA-Z\\d]{1,}$/u"',
      );
    }
  });
  it("Create a new Division with invalid length (greater than 10 characters)", async () => {
    try {
      await test.POST("odata/v4/admin/addDivision", {
        PurchaseOrg: "111111111111111111",
        Threshold: 1,
      });
    } catch (error) {
      expect(error.message).to.include(
        "400 - Value 111111111111111111 is not a valid String(10)",
      ); // Type mismatch or validation failure
    }
  });
  it("Create a new Division without mandatory code", async () => {
    try {
      await test.POST("odata/v4/admin/addDivision", {
        Threshold: 1000,
      });
    } catch (error) {
      expect(error.message).to.include("Value is required");
    }
  });
  it("Try adding a Division with a bad payload", async () => {
    const description = "Division Description";
    try {
      await test.POST("odata/v4/admin/addDivision", { description });
    } catch (error) {
      expect(error.message).to.include(
        '400 - Property "description" does not exist in AdminService.addDivision',
      );
    }
  });
  it("Create a Division with invalid Threshold (negative value)", async () => {
    const PurchaseOrg = "PO0002";
    const Threshold = -500; // Invalid negative value
    try {
      await test.POST("odata/v4/admin/addDivision", {
        PurchaseOrg,
        Threshold,
      });
    } catch (error) {
      expect(error.message).to.include(
        "400 - Value -500 is not in specified range [1, 2147483647]",
      ); // Value outside permitted range
    }
  });
});
