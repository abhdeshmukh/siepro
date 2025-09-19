const cds = require("@sap/cds");

describe("Testing Plants", () => {
  const { expect, test } = cds.test(__dirname + "/..");

  it("Create a new plant", async function () {
    const PlantCode = "PLANT1";
    const { data } = await test.POST("odata/v4/admin/addPlants", {
      PlantCode,
      IsEnableOnBehalf: true,
    });
    expect(data).to.exist;
    expect(data.PlantCode).to.equal(PlantCode);
  });

  it("Create a new plant with false", async function () {
    const PlantCode = "PLANT11";
    const { data } = await test.POST("odata/v4/admin/addPlants", {
      PlantCode,
      IsEnableOnBehalf: false,
    });
    expect(data).to.exist;
    expect(data.PlantCode).to.equal(PlantCode);
  });

  it("Create a new Plant with invalid code (special characters)", async () => {
    try {
      await test.POST("odata/v4/admin/addPlants", {
        PlantCode: "PL@001",
        IsEnableOnBehalf: true,
      });
    } catch (error) {
      expect(error.message).to.include(
        'is not in specified format "/^[a-zA-Z\\d]{1,}$/u"',
      );
    }
  });

  it("Create a new Plant with invalid length (greater than 10 characters)", async () => {
    const PlantCode = "111111111111111111"; // Length > 10
    try {
      await test.POST("odata/v4/admin/Plants", {
        PlantCode,
        IsEnableOnBehalf: true,
      });
    } catch (error) {
      expect(error.message).to.include(
        "400 - Value 111111111111111111 is not a valid String(10)",
      );
    }
  });

  it("Create a new Plant without mandatory code", async () => {
    try {
      await test.POST("odata/v4/admin/addPlants", {
        IsEnableOnBehalf: true,
      });
    } catch (error) {
      expect(error.message).to.include("Value is required");
    }
  });

  it("Create a new Plant with a non-boolean value for IsEnableOnBehalf", async () => {
    try {
      await test.POST("odata/v4/admin/addPlants", {
        PlantCode: "Ptest",
        IsEnableOnBehalf: "true", // String instead of boolean
      });
    } catch (error) {
      expect(error.message).to.include(
        "400 - Value true is not a valid Boolean",
      );
    }
  });

  it("Update plant IsEnableOnBehalf to true", async () => {
    const PlantCode = "PLANT2";
    const IsEnableOnBehalf = true; // formerly false
    const { data } = await test.POST("odata/v4/admin/addPlants", {
      PlantCode,
      IsEnableOnBehalf,
    });
    expect(data).to.exist;
    expect(data.PlantCode).to.equal(PlantCode);
    expect(data.IsEnableOnBehalf).to.equal(IsEnableOnBehalf);
  });
});
