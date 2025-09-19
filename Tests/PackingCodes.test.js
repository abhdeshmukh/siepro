const cds = require("@sap/cds");

describe("Testing PackingCodes", () => {
  const { expect, test } = cds.test(__dirname + "/..");

  it("Create a new PackingCode", async () => {
    const PackingCode = "PKG001";
    const Description = "Test";
    const { data } = await test.POST("odata/v4/admin/addPackingCodes", {
      PackingCode,
      Description,
    });
    expect(data.PackingCode).to.equal(PackingCode);
    expect(data.Description).to.equal(Description);
  });

  it("Create a new PackingCode with invalid code (special characters)", async () => {
    const PackingCode = "PKG@001"; // Invalid code with special character
    try {
      await test.POST("odata/v4/admin/addPackingCodes", {
        PackingCode,
        Description: "Packing Code Description",
      });
    } catch (error) {
      expect(error.message).to.include(
        '400 - Value "PKG@001" is not in specified format "/^[a-zA-Z\\d]{1,}$/u"',
      );
    }
  });

  it("Create a new PackingCode with invalid length (greater than 10 characters)", async () => {
    const PackingCode = "111111111111111111"; // Length > 10
    try {
      await test.POST("odata/v4/admin/addPackingCodes", {
        PackingCode,
        Description: "Packing Code Description",
      });
    } catch (error) {
      expect(error.message).to.include(
        "400 - Value 111111111111111111 is not a valid String(10)",
      );
    }
  });

  it("Create a new PackingCode with empty code", async () => {
    try {
      await test.POST("odata/v4/admin/addPackingCodes", {
        Description: "Packing Code Description",
      });
    } catch (error) {
      expect(error.message).to.include("Value is required"); // Type mismatch or validation failure related to the data type in a request
    }
  });
});
