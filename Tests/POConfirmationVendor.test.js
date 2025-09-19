const cds = require("@sap/cds");

describe("Testing POConfirmationVendor", () => {
  const { expect, test } = cds.test(__dirname + "/..");

  it("Create a new POConfirmationVendor", async () => {
    const { data } = await test.POST("odata/v4/admin/addPOConfirmationVendor", {
      VendorNo: "01",
      CompanyCode: "CC01",
      PurchaseOrg: "PO01",
      PlantCode: "PC01",
      ConfirmationNotification: true,
      ConfirmationOverDueNotification: true,
      ConfirmationNotificationFrequency: "DAILY",
      DeliveryNotification: true,
      DeliveryOverDueNotification: true,
      DeliveryNotificationFrequency: "DAILY",
      DeliveryReminderFirst: 1,
      DeliveryReminderSecond: 1,
      ConfirmationReminder: 1,
      ConfirmationOverDueReminder: 1,
    });

    expect(data.VendorNo).to.be.equal("01");
    expect(data.CompanyCode).to.be.equal("CC01");
    expect(data.PurchaseOrg).to.be.equal("PO01");
  });

  it("Create a new POConfirmationVendor with invalid code", async () => {
    try {
      await test.POST("odata/v4/admin/addPOConfirmationVendor", {
        VendorNo: "01a",
        CompanyCode: "CC01",
        PurchaseOrg: "PO01",
        PlantCode: "PC01",
        ConfirmationNotification: true,
        ConfirmationOverDueNotification: true,
        ConfirmationNotificationFrequency: "DAILY",
        DeliveryNotification: true,
        DeliveryOverDueNotification: true,
        DeliveryNotificationFrequency: "DAILY",
        DeliveryReminderFirst: 1,
        DeliveryReminderSecond: 1,
        ConfirmationReminder: 1,
        ConfirmationOverDueReminder: 1,
      });
    } catch (error) {
      expect(error.message).to.include("is not in specified format");
    }
  });

  it("Create a new POConfirmationVendor without mandatory value Type", async () => {
    try {
      await test.POST("odata/v4/admin/addPOConfirmationVendor", {
        VendorNo: "01",
        CompanyCode: "CC01",
        PurchaseOrg: "PO01",
        PlantCode: "PC01",
        ConfirmationNotification: true,
        ConfirmationOverDueNotification: true,
        ConfirmationNotificationFrequency: "DAILY",
        DeliveryNotification: true,
        DeliveryOverDueNotification: true,
        DeliveryNotificationFrequency: "DAILY",
        DeliveryReminderFirst: 1,
        DeliveryReminderSecond: 1,
        ConfirmationReminder: 1,
      });
    } catch (error) {
      expect(error.message).to.include("Value is required");
    }
  });

  it("Create a new POConfirmationVendor with wrong frequency values", async () => {
    try {
      await test.POST("odata/v4/admin/addPOConfirmationVendor", {
        VendorNo: "01",
        CompanyCode: "CC01",
        PurchaseOrg: "PO01",
        PlantCode: "PC01",
        ConfirmationNotification: true,
        ConfirmationOverDueNotification: true,
        ConfirmationNotificationFrequency: "MONTHLY",
        DeliveryNotification: true,
        DeliveryOverDueNotification: true,
        DeliveryNotificationFrequency: "DAILY",
        DeliveryReminderFirst: 1,
        DeliveryReminderSecond: 1,
        ConfirmationReminder: 1,
        ConfirmationOverDueReminder: 1,
      });
    } catch (error) {
      expect(error.message).to.include(
        "is invalid according to enum declaration {DAILY, WEEKLY}",
      );
    }
  });

  it("Create a new POConfirmationVendor with reminder values outside allowed range", async () => {
    try {
      await test.POST("odata/v4/admin/addPOConfirmationVendor", {
        VendorNo: "01",
        CompanyCode: "CC01",
        PurchaseOrg: "PO01",
        PlantCode: "PC01",
        ConfirmationNotification: true,
        ConfirmationOverDueNotification: true,
        ConfirmationNotificationFrequency: "DAILY",
        DeliveryNotification: true,
        DeliveryOverDueNotification: true,
        DeliveryNotificationFrequency: "DAILY",
        DeliveryReminderFirst: 101,
        DeliveryReminderSecond: 1,
        ConfirmationReminder: 1,
        ConfirmationOverDueReminder: 1,
      });
    } catch (error) {
      expect(error.message).to.include("is not in specified range [0, 100]");
    }
  });
});
