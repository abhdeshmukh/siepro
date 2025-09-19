const cds = require("@sap/cds");

describe("Testing ESNService", () => {
  const { expect, test } = cds.test(__dirname + "/..");

  it("Create a new ESNService record", async () => {
    const { data } = await test.POST("odata/v4/admin/addESNService", {
      ESN: "ESN001",
      SAPShort: "SAP001",
      Label: "Test Label",
      Synonyms: "Synonym1 Synonym2",
    });
    expect(data.ESN).to.equal("ESN001");
    expect(data.SAPShort).to.equal("SAP001");
    expect(data.Label).to.equal("Test Label");
    expect(data.Synonyms).to.equal("Synonym1 Synonym2");
  });

  it("Create an ESNService record with invalid ESN (special characters)", async () => {
    const ESN = "ESN@001"; // Invalid ESN with special character
    try {
      await test.POST("odata/v4/admin/ESNService", { ESN });
    } catch (error) {
      expect(error.message).to.include("ASSERT_FORMAT");
    }
  });

  it("Create an ESNService record with invalid ESN length (greater than 50 characters)", async () => {
    const ESN = "E".repeat(51); // Length > 50
    try {
      await test.POST("odata/v4/admin/addESNService", { ESN });
    } catch (error) {
      expect(error.message).to.include("400 - Value is not a valid String(50)");
    }
  });

  it("Create an ESNService record without mandatory ESN", async () => {
    try {
      await test.POST("odata/v4/admin/addESNService");
    } catch (error) {
      expect(error.message).to.include("Value is required");
    }
  });

  it("Create an ESNService record with invalid SAPShort length (greater than 10 characters)", async () => {
    const SAPShort = "S".repeat(11); // Length > 10
    try {
      await test.POST("odata/v4/admin/addESNService", {
        ESN: "ESN002",
        SAPShort,
      });
    } catch (error) {
      expect(error.message).to.include("is not a valid String(10)");
    }
  });

  it("Create an ESNService record with invalid Label length (greater than 100 characters)", async () => {
    const Label = "L".repeat(101); // Length > 100
    try {
      await test.POST("odata/v4/admin/addESNService", {
        ESN: "ESN003",
        Label,
      });
    } catch (error) {
      expect(error.message).to.include("is not a valid String(100)");
    }
  });

  it("Create an ESNService record with invalid Synonyms length (greater than 100 characters)", async () => {
    const Synonyms = "S".repeat(101); // Length > 100
    try {
      await test.POST("odata/v4/admin/addESNService", {
        ESN: "ESN004",
        Synonyms,
      });
    } catch (error) {
      expect(error.message).to.include("is not a valid String(100)");
    }
  });
});
