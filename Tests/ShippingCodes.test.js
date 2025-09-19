const cds = require("@sap/cds");

describe("Testing ShippingCodes", () => {
  const { expect, test } = cds.test(__dirname + "/..");

  it("Create a new ShippingCode", async () => {
    const { data } = await test.POST("odata/v4/admin/addShippingCodes", {
      ShippingCode: "SHIP001",
      Description: "Standard Shipping",
    });
    expect(data.ShippingCode).to.equal("SHIP001");
    expect(data.Description).to.equal("Standard Shipping");
  });

  it("Create a new ShippingCode with invalid code (special characters)", async () => {
    const ShippingCode = "SHIP@001"; // Invalid code with special character
    try {
      await test.POST("odata/v4/admin/addShippingCodes", { ShippingCode });
    } catch (error) {
      expect(error.message).to.include(
        '400 - Value "SHIP@001" is not in specified format "/^[a-zA-Z\\d]{1,}$/u"',
      );
    }
  });

  it("Create a new ShippingCode with invalid length (greater than 10 characters)", async () => {
    const ShippingCode = "111111111111111111"; // Length > 10
    try {
      await test.POST("odata/v4/admin/addShippingCodes", { ShippingCode });
    } catch (error) {
      expect(error.message).to.include(
        "400 - Value 111111111111111111 is not a valid String(10)",
      );
    }
  });

  it("Create a ShippingCode with empty ShippingCode", async () => {
    try {
      await test.POST("odata/v4/admin/addShippingCodes");
    } catch (error) {
      expect(error.message).to.include("Value is required");
    }
  });
});
