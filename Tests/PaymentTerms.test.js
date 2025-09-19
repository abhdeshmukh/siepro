const cds = require("@sap/cds");

describe("Testing PaymentTerms", () => {
  const { expect, test } = cds.test(__dirname + "/..");

  it("Create a new PaymentTerm", async () => {
    const PaymentTermskey = "TERM001";
    const Description = "Standard Payment Term";
    const { data } = await test.POST("odata/v4/admin/addPaymentTerms", {
      PaymentTermskey,
      Description,
    });
    expect(data.PaymentTermskey).to.equal(PaymentTermskey);
    expect(data.Description).to.equal(Description);
  });

  it("Create a new PaymentTerm with invalid code (special characters)", async () => {
    const PaymentTermskey = "TERM@001"; // Invalid code with special character
    try {
      await test.POST("odata/v4/admin/addPaymentTerms", {
        PaymentTermskey,
        Description: "Payment Term Description",
      });
    } catch (error) {
      expect(error.message).to.include(
        '400 - Value "TERM@001" is not in specified format "/^[a-zA-Z\\d]{1,}$/u"',
      );
    }
  });

  it("Create a new PaymentTerm with invalid length (greater than 10 characters)", async () => {
    const PaymentTermskey = "111111111111111111"; // Length > 10
    try {
      await test.POST("odata/v4/admin/addPaymentTerms", {
        PaymentTermskey,
        Description: "Payment Term Description",
      });
    } catch (error) {
      expect(error.message).to.equal(
        "400 - Value 111111111111111111 is not a valid String(10)",
      );
    }
  });

  it("Create a new PaymentTerm without mandatory code", async () => {
    try {
      await test.POST("odata/v4/admin/addPaymentTerms", {
        Description: "Payment Term Description",
      });
    } catch (error) {
      expect(error.message).to.include("Value is required"); // Type mismatch or validation failure related to the data type in a request
    }
  });
});
