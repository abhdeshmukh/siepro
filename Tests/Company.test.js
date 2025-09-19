const cds = require("@sap/cds");

describe("Testing CompanyCodes", () => {
  const { expect, test } = cds.test(__dirname + "/..");

  it("Create a new Company", async () => {
    const { data } = await test.POST("odata/v4/admin/addCompany", {
      CompanyCode: "COMP001",
    });
    expect(data.CompanyCode).to.equal("COMP001");
  });

  it("Create a new Company with invalid code (special characters)", async () => {
    const CompanyCode = "COMP@001"; // Invalid code with special character
    try {
      await test.POST("odata/v4/admin/addCompany", { CompanyCode });
    } catch (error) {
      expect(error.message).to.include(
        'is not in specified format "/^[a-zA-Z\\d]{1,}$/u"',
      );
    }
  });

  it("Create a new Company with invalid length (greater than 10 characters)", async () => {
    try {
      await test.POST("odata/v4/admin/addCompany", {
        CompanyCode: "aA1111111111",
      });
    } catch (error) {
      expect(error.message).to.include(
        "aA1111111111 is not a valid String(10)",
      );
    }
  });

  it("Create a Company without mandatory Company code", async () => {
    try {
      await test.POST("odata/v4/admin/addCompany");
    } catch (error) {
      expect(error.message).to.include("Value is required");
    }
  });
});
