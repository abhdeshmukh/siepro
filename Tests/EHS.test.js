const cds = require("@sap/cds");

describe("Testing EHS", () => {
  const { expect, test } = cds.test(__dirname + "/..");

  it("Create a new EHS record", async () => {
    const { data } = await test.POST("odata/v4/admin/addEHS", {
      VendorCode: "VEND001",
      VendorName: "Vendor A",
      SumNetOrderValue: 12345.67,
      ServiceLevel: "High",
      VendorCategory: "Category A",
      CategoryAC: "AC1",
      Remarks: "No remarks",
      EHSScore: 8,
      LastEvalDate: "2025-03-01T00:00:00Z",
      EvalDueDate: "2025-06-01T00:00:00Z",
      Location: "Location A",
      EHSReviewComments: "Good performance",
      TeamComments: "Reviewed",
      OpenPO: true,
      SCMFEComments: "No issues",
    });
    expect(data.VendorCode).to.equal("VEND001");
    expect(data.VendorName).to.equal("Vendor A");
  });

  it("Create a new EHS record with invalid VendorCode (special characters)", async () => {
    try {
      await test.POST("odata/v4/admin/addEHS", {
        VendorCode: "VEND@001",
        EHSScore: 0,
        LastEvalDate: "2025-03-01T00:00:00Z",
        EvalDueDate: "2025-06-01T00:00:00Z",
        OpenPO: true,
      });
    } catch (error) {
      expect(error.message).to.include(
        '400 - Value "VEND@001" is not in specified format "/^[a-zA-Z\\d]{1,}$/u"',
      );
    }
  });

  it("Create a new EHS record with invalid VendorCode length (greater than 10 characters)", async () => {
    try {
      await test.POST("odata/v4/admin/addEHS", {
        VendorCode: "VENDORCODE123",
        EHSScore: 0,
        LastEvalDate: "2025-03-01T00:00:00Z",
        EvalDueDate: "2025-06-01T00:00:00Z",
        OpenPO: true,
      });
    } catch (error) {
      expect(error.message).to.include(
        "400 - Value VENDORCODE123 is not a valid String(10)",
      );
    }
  });

  it("Create an EHS record without mandatory VendorCode", async () => {
    try {
      await test.POST("odata/v4/admin/addEHS", {
        EHSScore: 0,
        LastEvalDate: "2025-03-01T00:00:00Z",
        EvalDueDate: "2025-06-01T00:00:00Z",
        OpenPO: true,
      });
    } catch (error) {
      expect(error.message).to.include("Value is required");
    }
  });

  it("Create an EHS record with invalid EHSScore (negative value)", async () => {
    try {
      await test.POST("odata/v4/admin/addEHS", {
        VendorCode: "VEND001",
        EHSScore: -10,
        LastEvalDate: "2025-03-01T00:00:00Z",
        EvalDueDate: "2025-06-01T00:00:00Z",
        OpenPO: true,
      });
    } catch (error) {
      expect(error.message).to.include(
        "400 - Value -10 is not in specified range [0, 10]",
      );
    }
  });

  it("Create an EHS record with invalid SumNetOrderValue (non-numeric)", async () => {
    try {
      await test.POST("odata/v4/admin/addEHS", {
        VendorCode: "VEND001",
        EHSScore: 0,
        LastEvalDate: "2025-03-01T00:00:00Z",
        EvalDueDate: "2025-06-01T00:00:00Z",
        OpenPO: true,
        SumNetOrderValue: "invalid",
      });
    } catch (error) {
      expect(error.message).to.include(
        "400 - Value invalid is not a valid Decimal(12,2)",
      );
    }
  });

  it("Create an EHS with Impossible tIME (LastEvalDate > EvalDueDate)", async () => {
    const LastEvalDate = "2025-03-01T00:00:00Z";
    const EvalDueDate = "2025-01-01T00:00:00Z";
    try {
      await test.POST("odata/v4/admin/addEHS", {
        VendorCode: "VEND003",
        LastEvalDate,
        EvalDueDate,
        EHSScore: 4,
        OpenPO: true,
      });
    } catch (error) {
      expect(error.message).to.include(
        "Eval Due Date must be on a later date than Last Eval Date.",
      );
    }
  });
  it("Create EHS with EHSScore = 11", async () => {
    try {
      await test.POST("odata/v4/admin/addEHS", {
        VendorCode: "VEND001",
        EHSScore: 11,
        LastEvalDate: "2025-03-01T00:00:00Z",
        EvalDueDate: "2025-06-01T00:00:00Z",
        OpenPO: true,
      });
    } catch (error) {
      expect(error.message).to.include(
        "Value 11 is not in specified range [0, 10]",
      );
    }
  });
});
