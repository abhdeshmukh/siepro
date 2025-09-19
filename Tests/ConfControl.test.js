const cds = require("@sap/cds");

describe("Testing ConfControl", () => {
  const { expect, test } = cds.test(__dirname + "/..");

  it("Create a new ConfControl", async () => {
    const { data } = await test.POST("odata/v4/admin/addConfControl", {
      ConfControlKey: "ConfCont1",
    });
    expect(data.ConfControlKey).to.equal("ConfCont1");
  });

  it("Create a new ConfControl with invalid code (special characters)", async () => {
    const ConfControlKey = "COMP@001"; // Invalid code with special character
    try {
      await test.POST("odata/v4/admin/addConfControl", { ConfControlKey });
    } catch (error) {
      expect(error.message).to.include(
        '400 - Value "COMP@001" is not in specified format "/^[a-zA-Z\\d]{1,}$/u"',
      );
    }
  });

  it("Create a new ConfControl with invalid length (greater than 10 characters)", async () => {
    const ConfControlKey = "111111111111111111"; // Length > 10
    try {
      await test.POST("odata/v4/admin/addConfControl", { ConfControlKey });
    } catch (error) {
      expect(error.message).to.include(
        "400 - Value 111111111111111111 is not a valid String(10)",
      );
    }
  });

  it("Create a ConfControl with empty ConfControl code", async () => {
    try {
      await test.POST("odata/v4/admin/addConfControl");
    } catch (error) {
      expect(error.message).to.include("Value is required");
    }
  });
});
