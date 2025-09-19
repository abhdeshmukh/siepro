const cds = require("@sap/cds");
describe("Testing ESNData", () => {
  const { expect, test } = cds.test(__dirname + "/..");
  it("Create a new ESN", async () => {
    const Esn = "ESN001";
    const Label = "ESN Label 1";
    const Synonyms = "Synonym1, Synonym2";
    const { data } = await test.POST("odata/v4/admin/addESN", {
      Esn,
      Label,
      Synonyms,
    });
    expect(data.Esn).to.equal(Esn);
    expect(data.Label).to.equal(Label);
    expect(data.Synonyms).to.equal(Synonyms);
  });
  it("Create a new ESN with invalid ESN code (special characters)", async () => {
    const Esn = "ESN@001"; // Invalid code with special character
    const Label = "ESN Label 2";
    const Synonyms = "Invalid, Special";
    try {
      await test.POST("odata/v4/admin/addESN", { Esn, Label, Synonyms });
    } catch (error) {
      expect(error.message).to.include(
        'Value "ESN@001" is not in specified format "/^[a-zA-Z\\d]{1,}$/u"',
      );
    }
  });
  it("Create a new ESN with invalid length (greater than 50)", async () => {
    const Esn = "ESN001ESN001ESN001ESN001ESN001ESN001111111111111111111"; // Length > 50
    const Label = "ESN Label 3";
    const Synonyms = "Long, Invalid";
    try {
      await test.POST("odata/v4/admin/addESN", { Esn, Label, Synonyms });
    } catch (error) {
      expect(error.message).to.include("is not a valid String(50)"); // Type mismatch or validation failure
    }
  });
  it("Create an ESN without mandatory ESN code", async () => {
    try {
      await test.POST("odata/v4/admin/addESN");
    } catch (error) {
      expect(error.message).to.include("Value is required");
    }
  });
});
