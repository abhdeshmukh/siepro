const cds = require("@sap/cds");
describe("Testing PartnerCodes", () => {
  const { expect, test } = cds.test(__dirname + "/..");
  it("Create a new PartnerCode", async () => {
    const PartnerCode = "PART001";
    const Description = "Test Partner";
    const { data } = await test.POST("odata/v4/admin/addPartnerCodes", {
      PartnerCode,
      Description,
    });
    expect(data.PartnerCode).to.equal(PartnerCode);
    expect(data.Description).to.equal(Description);
  });
  it("Create a new PartnerCode with invalid code (special characters)", async () => {
    const PartnerCode = "PART@001"; // Invalid code with special character
    try {
      await test.POST("odata/v4/admin/addPartnerCodes", {
        PartnerCode,
        Description: "Partner Code Description",
      });
    } catch (error) {
      expect(error.message).to.include(
        '400 - Value "PART@001" is not in specified format "/^[a-zA-Z\\d]{1,}$/u"',
      );
    }
  });
  it("Create a new PartnerCode with invalid length (greater than 10 characters)", async () => {
    const PartnerCode = "111111111111111111"; // Length > 10
    try {
      await test.POST("odata/v4/admin/addPartnerCodes", {
        PartnerCode,
        Description: "Partner Code Description",
      });
    } catch (error) {
      expect(error.message).to.include(
        "400 - Value 111111111111111111 is not a valid String(10)",
      );
    }
  });
  it("Create a new PartnerCode without mandatory code", async () => {
    try {
      await test.POST("odata/v4/admin/addPartnerCodes", {
        Description: "Partner Code Description",
      });
    } catch (error) {
      expect(error.message).to.include("Value is required"); // Type mismatch or validation failure related to the data type in a request
    }
  });
});
