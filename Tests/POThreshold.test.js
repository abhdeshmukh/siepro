const cds = require("@sap/cds");

describe("Testing POThreshold", () => {
  const { expect, test } = cds.test(__dirname + "/..");

  it("Create a new POThreshold record", async () => {
    const { data } = await test.POST("odata/v4/admin/addPOThreshold", {
      Strat: "STRAT001",
      Code1: "CODE001",
      Code2: "CODE002",
      Code3: "CODE003",
      Code4: "CODE004",
      Code5: "CODE005",
      Code6: "CODE006",
      Code7: "CODE007",
      Code8: "CODE008",
      Group: "GROUP001",
      ReleaseStrategy: "REL001",
      ThresholdValueLeast: "0",
      ThresholdValueMost: "0",
      Operator: ">=",
      Value: "15",
    });
    expect(data.Strat).to.equal("STRAT001");
  });

  it("Create a POThreshold record with invalid Strat (special characters)", async () => {
    try {
      await test.POST("odata/v4/admin/addPOThreshold", {
        Strat: "STRAT@001",
        Code1: "CODE001",
        Code2: "CODE002",
        Code3: "CODE003",
        Code4: "CODE004",
        Code5: "CODE005",
        Code6: "CODE006",
        Code7: "CODE007",
        Code8: "CODE008",
        Group: "GROUP001",
        ReleaseStrategy: "REL001",
        ThresholdValueLeast: "0",
        ThresholdValueMost: "0",
        Operator: ">=",
        Value: "15",
      });
    } catch (error) {
      expect(error.message).to.include(
        '400 - Value "STRAT@001" is not in specified format "/^[a-zA-Z\\d]{1,}$/u"',
      );
    }
  });

  it("Create a POThreshold record with invalid Strat length (greater than 10 characters)", async () => {
    const Strat = "STRATEGY12345"; // Length > 10
    try {
      await test.POST("odata/v4/admin/addPOThreshold", { Strat });
    } catch (error) {
      expect(error.message).to.include(
        "400 - Value STRATEGY12345 is not a valid String(10)",
      );
    }
  });
  it("Create a POThreshold record with invalid ThresholdValueMost (non-numeric)", async () => {
    try {
      await test.POST("odata/v4/admin/addPOThreshold", {
        Strat: "STRAT001",
        Code1: "CODE001",
        Code2: "CODE002",
        Code3: "CODE003",
        Code4: "CODE004",
        Code5: "CODE005",
        Code6: "CODE006",
        Code7: "CODE007",
        Code8: "CODE008",
        Group: "GROUP001",
        ReleaseStrategy: "REL001",
        ThresholdValueLeast: "invalid",
        ThresholdValueMost: "0",
        Operator: ">=",
        Value: "15",
      });
    } catch (error) {
      expect(error.message).to.include(
        '400 - Value "invalid" is not in specified format "/^\\d{0,10}$/u"',
      );
    }
  });

  it("Create a POThreshold record with invalid ThresholdValue (ThresholdValueLeast > ThresholdValueMost)", async () => {
    const ThresholdValueLeast = 30;
    const ThresholdValueMost = 20; // Invalid: Least > Most
    try {
      await test.POST("odata/v4/admin/addPOThreshold", {
        Strat: "STRAT001",
        Code1: "CODE001",
        Code2: "CODE002",
        Code3: "CODE003",
        Code4: "CODE004",
        Code5: "CODE005",
        Code6: "CODE006",
        Code7: "CODE007",
        Code8: "CODE008",
        Group: "GROUP001",
        ReleaseStrategy: "REL001",
        ThresholdValueLeast: "30",
        ThresholdValueMost: "20",
        Operator: ">=",
        Value: "15",
      });
    } catch (error) {
      expect(error.message).to.include(
        "400 - Threshold Value Most must be greater than Threshold Value Least.",
      );
    }
  });

  it("Create a POThreshold record without mandatory Strat", async () => {
    try {
      await test.POST("odata/v4/admin/addPOThreshold", {
        Code1: "CODE001",
        Code2: "CODE002",
        Code3: "CODE003",
        Code4: "CODE004",
        Code5: "CODE005",
        Code6: "CODE006",
        Code7: "CODE007",
        Code8: "CODE008",
        Group: "GROUP001",
        ReleaseStrategy: "REL001",
        ThresholdValueLeast: "0",
        ThresholdValueMost: "0",
        Operator: ">=",
        Value: "15",
      });
    } catch (error) {
      expect(error.message).to.include("Value is required");
    }
  });
});
