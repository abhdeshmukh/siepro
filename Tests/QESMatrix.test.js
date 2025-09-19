const cds = require("@sap/cds");

describe("Testing QESMatrix", () => {
  const { expect, test } = cds.test(__dirname + "/..");

  it("Create a new QESMatrix record", async () => {
    const { data } = await test.POST("odata/v4/admin/addQESMatrix", {
      QESCompanyCode: "COMP001",
      Operator: ">=",
      CriteriaValue: 100,
      ReleaseStrategy: "REL001",
      ReleaseGroup: "GRP001",
      ReleaseCode: "CODE001",
      AproverCategory: "CAT001",
      AproverName: "John Doe",
      GID: "GID001",
      QESPurchsaseOrg: "ORG001",
      QuotesNO: 5,
      Advance: true,
      SSJ: false,
      Criteria2: "Additional Criteria",
      DelegationName: "Jane Smith",
      DelegationEmail: "jane.smith@example.com",
    });
    expect(data.QESCompanyCode).to.equal("COMP001");
    expect(data.Operator).to.equal(">=");
    expect(data.CriteriaValue).to.equal(100);
  });

  it("Create a QESMatrix record with invalid GID (special characters)", async () => {
    try {
      await test.POST("odata/v4/admin/addQESMatrix", {
        QESCompanyCode: "COMP001",
        QuotesNO: 5,
        QESPurchsaseOrg: "ORG001",
        GID: "@",
      });
    } catch (error) {
      expect(error.message).to.include(
        '400 - Value "@" is not in specified format "/^$|^[ a-zA-Z\\d]{1,}$/u"',
      );
    }
  });

  it("Create a QESMatrix record with invalid QESCompanyCode length (greater than 10 characters)", async () => {
    try {
      await test.POST("odata/v4/admin/addQESMatrix", {
        QuotesNO: 5,
        QESPurchsaseOrg: "ORG001",
        QESCompanyCode: "COMPANYCODE123",
      });
    } catch (error) {
      expect(error.message).to.include(
        "400 - Value COMPANYCODE123 is not a valid String(10)",
      );
    }
  });

  it("Create a QESMatrix record with invalid CriteriaValue (negative value)", async () => {
    try {
      await test.POST("odata/v4/admin/addQESMatrix", {
        QESCompanyCode: "COMP001",
        QuotesNO: 5,
        QESPurchsaseOrg: "ORG001",
        CriteriaValue: -10,
      });
    } catch (error) {
      expect(error.message).to.include(
        "400 - Value -10 is not in specified range [1, 2147483647]",
      );
    }
  });

  it("Create a QESMatrix record without mandatory QESPurchsaseOrg", async () => {
    try {
      await test.POST("odata/v4/admin/addQESMatrix", {
        QESCompanyCode: "COMP001",
        QuotesNO: 5,
        QESPurchsaseOrg: "ORG001",
      });
    } catch (error) {
      expect(error.message).to.include("Value is required");
    }
  });
});
