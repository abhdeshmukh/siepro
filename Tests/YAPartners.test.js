const cds = require("@sap/cds");

describe("Testing YAPartners", () => {
  const { expect, test } = cds.test(__dirname + "/..");

  it("Create a new YAPartner", async () => {
    const { data } = await test.POST("odata/v4/admin/addYAPartners", {
      YACode: "YA001",
    });
    expect(data.YACode).to.equal("YA001");
  });

  it("Create a new YAPartner with invalid code (special characters)", async () => {
    const YACode = "YA@001"; // Invalid code with special character
    try {
      await test.POST("odata/v4/admin/addYAPartners", { YACode });
    } catch (error) {
      expect(error.message).to.include(
        '400 - Value "YA@001" is not in specified format "/^[a-zA-Z\\d]{1,}$/u"',
      );
    }
  });

  it("Create a new YAPartner with invalid length (greater than 10 characters)", async () => {
    const YACode = "111111111111111111"; // Length > 10
    try {
      await test.POST("odata/v4/admin/addYAPartners", { YACode });
    } catch (error) {
      expect(error.message).to.include(
        "400 - Value 111111111111111111 is not a valid String(10)",
      );
    }
  });

  it("Create a YAPartner with empty YACode", async () => {
    try {
      await test.POST("odata/v4/admin/addYAPartners");
    } catch (error) {
      expect(error.message).to.include("Value is required");
    }
  });
});
