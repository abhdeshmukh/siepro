const cds = require("@sap/cds");

describe("Testing Clauses", () => {
  const { expect, test } = cds.test(__dirname + "/..");

  it("Create a new Clause", async () => {
    const { data } = await test.POST("odata/v4/admin/addClauses", {
      Clause: "C01",
      CompanyCode: "CC01",
    });

    expect(data.Clause).to.be.equal("C01");
    expect(data.CompanyCode).to.be.equal("CC01");
  });

  it("Create a new Clause with invalid code", async () => {
    try {
      await test.POST("odata/v4/admin/addClauses", {
        Clause: "C01!",
        CompanyCode: "CC01",
      });
    } catch (error) {
      expect(error.message).to.include("is not in specified format");
    }
  });

  it("Create a new Clause without mandatory value Type", async () => {
    try {
      await test.POST("odata/v4/admin/addClauses", {
        Clause: "C01",
        Description: "No company code",
      });
    } catch (error) {
      expect(error.message).to.include("Value is required");
    }
  });
});
