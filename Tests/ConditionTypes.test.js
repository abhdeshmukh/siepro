const cds = require("@sap/cds");

describe("Testing ConditionTypes", () => {
  const { expect, test } = cds.test(__dirname + "/..");

  it("Create a new Condition Type", async () => {
    const { data } = await test.POST("odata/v4/admin/addConditionTypes", {
      ConditionType: "CT01",
    });

    expect(data.ConditionType).to.be.equal("CT01");
    expect(data.Description).to.be.equal(undefined);
  });

  it("Create a new Condition Type with invalid code", async () => {
    try {
      await test.POST("odata/v4/admin/addConditionTypes", {
        ConditionType: "CT01!",
      });
    } catch (error) {
      expect(error.message).to.include("is not in specified format");
    }
  });

  it("Create a new Condition Type without mandatory value Type", async () => {
    try {
      await test.POST("odata/v4/admin/addConditionTypes", {
        Description: "No mandatory value",
      });
    } catch (error) {
      expect(error.message).to.include("Value is required");
    }
  });
});
