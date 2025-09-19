const cds = require("@sap/cds");

describe("Testing GLAccounts", () => {
  const { expect, test } = cds.test(__dirname + "/..");

  it("Create a new GL Account", async () => {
    const GLAccount = "GLA0011";
    const Description = "Test GL Account";
    const { data } = await test.POST("odata/v4/admin/addGLAccounts", {
      GLAccount,
      Description,
    });
    expect(data.GLAccount).to.equal(GLAccount);
    expect(data.Description).to.equal(Description);
  });

  it("Create a new GL Account with invalid code (special characters)", async () => {
    const GLAccount = "GL@001"; // Invalid code with special character
    const Description = "Invalid GL Account";
    try {
      await test.POST("odata/v4/admin/addGLAccounts", {
        GLAccount,
        Description,
      });
    } catch (error) {
      expect(error.message).to.include(
        '400 - Value "GL@001" is not in specified format "/^[a-zA-Z\\d]{1,}$/u"',
      );
    }
  });

  it("Create a new GL Account with invalid length (greater than 10 characters)", async () => {
    const GLAccount = "111111111111111111"; // Length > 10
    const Description = "Invalid GL Account";
    try {
      await test.POST("odata/v4/admin/addGLAccounts", {
        GLAccount,
        Description,
      });
    } catch (error) {
      expect(error.message).to.include(
        "400 - Value 111111111111111111 is not a valid String(10)",
      );
    }
  });

  it("Create a new GL Account without mandatory code", async () => {
    const Description = "Empty GL Account";
    try {
      await test.POST("odata/v4/admin/addGLAccounts", { Description });
    } catch (error) {
      expect(error.message).to.include("Value is required");
    }
  });

  it("Try adding a GL Account with a Bad payload", async () => {
    const GLAccountCode = "GLA002";
    try {
      await test.POST("odata/v4/admin/addGLAccounts", { GLAccountCode });
    } catch (error) {
      expect(error.message).to.include(
        '400 - Property "GLAccountCode" does not exist in AdminService.addGLAccounts',
      );
    }
  });
});
