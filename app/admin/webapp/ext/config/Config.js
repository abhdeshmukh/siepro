sap.ui.define([], function () {
  "use strict";

  function constructQESCriteria(data) {
    return data.map((row) => {
      row.QESCriteria = `${row.Operator} ${row.CriteriaValue}`;
      return row;
    });
  }
  function constructThresholdValue(data) {
    return data.map((row) => {
      row.ThresholdValue = `${row.ThresholdValueLeast}  ${row.ThresholdValueMost} ${row.Operator} ${row.Value}`;
      return row;
    });
  }

  return {
    spreadSheetConfig: function () {
      return {
        EsnData: {
          spreadSheetImportOptions: {
            async: true,
            strict: true,
            tableId: "admin::UserInfoMain--idEsnTable-content-innerTable",
            entitySet: "EsnData",
            columns: ["Esn", "Label", "Synonyms"],
            spreadsheetFileName: "EsnData.xlsx",
            mandatoryFields: ["Esn", "Label", "Synonyms"],
            duplicateColumns: ["Esn"],
            hidePreview: true,
            deepDownloadConfig: {
              addKeysToExport: true,
              showOptions: false,
              filename: "EsnData",
            },
            showDownloadButton: true,
          },
          uniqueKeys: ["Esn"],
        },
        UserInfo: {
          spreadSheetImportOptions: {
            async: true,
            tableId: "admin::UserInfoMain--idUserInfoTable-content-innerTable",
            entitySet: "UserInfo",
            spreadsheetFileName: "UserInfo.xlsx",
            mandatoryFields: ["GID", "IsActive", "EmailAddress"],
            excludeColumns: [
              "modifiedAt",
              "modifiedBy",
              "createdAt",
              "createdBy",
            ],
            duplicateColumns: ["GID"],
            hidePreview: true,
            activateDraft: false,
          },
          uniqueKeys: ["GID", "IsActive"],
        },
        CostCenters: {
          spreadSheetImportOptions: {
            async: true,
            tableId:
              "admin::UserInfoMain--idCostCenterTable-content-innerTable",
            entitySet: "CostCenters",
            columns: ["CostCenter", "Description"],
            spreadsheetFileName: "CostCenters.xlsx",
            mandatoryFields: ["CostCenter", "Description"],
            duplicateColumns: ["CostCenter"],
            hidePreview: true,
            deepDownloadConfig: {
              addKeysToExport: true,
              showOptions: false,
              filename: "CostCenters",
            },
            showDownloadButton: true,
          },
          uniqueKeys: ["CostCenter"],
        },
        PaymentTerms: {
          spreadSheetImportOptions: {
            async: true,
            tableId:
              "admin::UserInfoMain--idPaymentTermsTable-content-innerTable", // Define the table ID for the UI
            entitySet: "PaymentTerms",
            columns: [
              "PaymentTermskey",
              "DayLimit",
              "Description",
              "PaymentTermExplanation",
              "CashDiscount1Days",
              "CashDiscount1Percent",
              "CashDiscount2Days",
              "CashDiscount2Percent",
              "NetPaymentDays",
            ], // The fields to be imported
            spreadsheetFileName: "PaymentTerms.xlsx",
            mandatoryFields: ["PaymentTermskey", "Description"],
            duplicateColumns: ["PaymentTermskey"], // Assuming PaymentTermskey should be unique
            hidePreview: true,
            deepDownloadConfig: {
              addKeysToExport: true,
              showOptions: false,
              filename: "PaymentTerms",
            },
            showDownloadButton: true,
          },
          uniqueKeys: ["PaymentTermskey"],
        },
        PartnerCodes: {
          spreadSheetImportOptions: {
            async: true,
            tableId:
              "admin::UserInfoMain--idPartnerCodesTable-content-innerTable",
            entitySet: "PartnerCodes",
            columns: ["PartnerCode", "Description"], // Specifies which fields are considered
            spreadsheetFileName: "PartnerCodes.xlsx",
            mandatoryFields: ["PartnerCode", "Description"],
            duplicateColumns: ["PartnerCode"],
            hidePreview: true,
            deepDownloadConfig: {
              addKeysToExport: true,
              showOptions: false,
              filename: "PartnerCodes",
            },
            showDownloadButton: true,
          },
          uniqueKeys: ["PartnerCode"],
        },
        GLAccounts: {
          spreadSheetImportOptions: {
            async: true,
            tableId: "admin::UserInfoMain--idGLAccountTable-content-innerTable",
            entitySet: "GLAccounts",
            columns: ["GLAccount", "Description"],
            spreadsheetFileName: "GLAccounts.xlsx",
            mandatoryFields: ["GLAccount"],
            duplicateColumns: ["GLAccount"],
            hidePreview: true,
            deepDownloadConfig: {
              addKeysToExport: true,
              showOptions: false,
              filename: "GLAccounts",
            },
            showDownloadButton: true,
          },
          uniqueKeys: ["GLAccount"],
        },
        PackingCodes: {
          spreadSheetImportOptions: {
            async: true,
            tableId:
              "admin::UserInfoMain--idPackingCodesTable-content-innerTable",
            entitySet: "PackingCodes",
            columns: ["PackingCode", "Description"], // Specifies which fields are considered
            spreadsheetFileName: "PackingCodes.xlsx",
            mandatoryFields: ["PackingCode"],
            duplicateColumns: ["PackingCode"],
            hidePreview: true,
            deepDownloadConfig: {
              addKeysToExport: true,
              showOptions: false,
              filename: "PackingCodes",
            },
            showDownloadButton: true,
          },
          uniqueKeys: ["PackingCode"],
        },
        PurchaseOrganizations: {
          spreadSheetImportOptions: {
            async: true,
            tableId: "admin::UserInfoMain--idDivisionTable-content-innerTable",
            entitySet: "PurchaseOrganizations",
            columns: ["PurchaseOrg", "Threshold"], // Specifies which fields are considered
            spreadsheetFileName: "division.xlsx",
            mandatoryFields: ["PurchaseOrg", "Threshold"],
            duplicateColumns: ["PurchaseOrg"],
            hidePreview: true,
            deepDownloadConfig: {
              addKeysToExport: true,
              showOptions: false,
              filename: "division",
            },
            showDownloadButton: true,
          },
          uniqueKeys: ["PurchaseOrg"],
        },
        Plants: {
          spreadSheetImportOptions: {
            async: true,
            tableId: "admin::UserInfoMain--idPlantCodeTable-content-innerTable",
            entitySet: "Plants",
            columns: ["PlantCode", "IsEnableOnBehalf"], // Specifies which fields are considered
            spreadsheetFileName: "Plants.xlsx",
            mandatoryFields: ["PlantCode", "IsEnableOnBehalf"],
            duplicateColumns: ["PlantCode"],
            hidePreview: true,
            deepDownloadConfig: {
              addKeysToExport: true,
              showOptions: false,
              filename: "Plants",
            },
            showDownloadButton: true,
          },
          uniqueKeys: ["PlantCode"],
        },
        CompanyCodes: {
          spreadSheetImportOptions: {
            async: true,
            tableId:
              "admin::UserInfoMain--idCompanyCodeTable-content-innerTable",
            entitySet: "CompanyCodes",
            columns: ["CompanyCode"], // Specifies which fields are considered
            spreadsheetFileName: "CompanyCodes.xlsx",
            mandatoryFields: ["CompanyCode"],
            duplicateColumns: ["CompanyCode"],
            hidePreview: true,
            deepDownloadConfig: {
              addKeysToExport: true,
              showOptions: false,
              filename: "CompanyCodes",
            },
            showDownloadButton: true,
          },
          uniqueKeys: ["CompanyCode"],
        },
        ConfControl: {
          spreadSheetImportOptions: {
            async: true,
            tableId:
              "admin::UserInfoMain--idConfControlTable-content-innerTable",
            entitySet: "ConfControl",
            columns: ["ConfControlKey", "Description"], // Specifies which fields are considered
            spreadsheetFileName: "ConfControl.xlsx",
            mandatoryFields: ["ConfControlKey"],
            duplicateColumns: ["ConfControlKey"],
            hidePreview: true,
            deepDownloadConfig: {
              addKeysToExport: true,
              showOptions: false,
              filename: "ConfControl",
            },
            showDownloadButton: true,
          },
          uniqueKeys: ["ConfControl"],
        },

        YAPartners: {
          spreadSheetImportOptions: {
            async: true,
            tableId:
              "admin::UserInfoMain--idYAPartnersTable-content-innerTable",
            entitySet: "YAPartners",
            columns: ["YACode"], // Specifies which fields are considered
            spreadsheetFileName: "YAPartners.xlsx",
            mandatoryFields: ["YACode"],
            duplicateColumns: ["YACode"],
            hidePreview: true,
            deepDownloadConfig: {
              addKeysToExport: true,
              showOptions: false,
              filename: "YAPartners",
            },
            showDownloadButton: true,
          },
          uniqueKeys: ["YAPartner"],
        },

        ShippingCodes: {
          spreadSheetImportOptions: {
            async: true,
            tableId:
              "admin::UserInfoMain--idShippingCodesTable-content-innerTable",
            entitySet: "ShippingCodes",
            columns: ["ShippingCode", "Description"], // Specifies which fields are considered
            spreadsheetFileName: "ShippingCodes.xlsx",
            mandatoryFields: ["ShippingCode"],
            duplicateColumns: ["ShippingCode"],
            hidePreview: true,
            deepDownloadConfig: {
              addKeysToExport: true,
              showOptions: false,
              filename: "ShippingCodes",
            },
            showDownloadButton: true,
          },
          uniqueKeys: ["ShippingCode"],
        },

        EHS: {
          spreadSheetImportOptions: {
            async: true,
            tableId: "admin::UserInfoMain--idEHSTable-content-innerTable",
            entitySet: "EHS",
            columns: [
              "VendorCode",
              "VendorName",
              "SumNetOrderValue",
              "ServiceLevel",
              "VendorCategory",
              "CategoryAC",
              "Remarks",
              "EHSScore",
              "LastEvalDate",
              "EvalDueDate",
              "Location",
              "EHSReviewComments",
              "TeamComments",
              "OpenPO",
              "SCMFEComments",
            ], // Specifies which fields are considered
            spreadsheetFileName: "EHS.xlsx",
            mandatoryFields: ["VendorCode", "EHSScore", "OpenPO"],
            duplicateColumns: ["VendorCode"],
            hidePreview: true,
            deepDownloadConfig: {
              addKeysToExport: true,
              showOptions: false,
              filename: "EHS",
            },
            showDownloadButton: true,
          },
          uniqueKeys: ["EHS"],
        },

        POThreshold: {
          spreadSheetImportOptions: {
            async: true,
            tableId:
              "admin::UserInfoMain--idPOThresholdTable-content-innerTable",
            entitySet: "POThreshold",
            columns: [
              "Strat",
              "Code1",
              "Code2",
              "Code3",
              "Code4",
              "Code5",
              "Code6",
              "Code7",
              "Code8",
              "Group",
              "ReleaseStrategy",
              "ThresholdValueLeast",
              "ThresholdValueMost",
              "Operator",
              "Value",
            ], // Specifies which fields are considered
            spreadsheetFileName: "POThreshold.xlsx",
            mandatoryFields: ["Strat"],
            duplicateColumns: ["Strat"],
            hidePreview: true,
            deepDownloadConfig: {
              addKeysToExport: true,
              showOptions: false,
              filename: "POThreshold",
            },
            showDownloadButton: true,
            beforeUpload: constructThresholdValue,
          },
          uniqueKeys: ["POThreshold"],
        },
        TaxCodes: {
          spreadSheetImportOptions: {
            async: true,
            tableId: "admin::UserInfoMain--idTaxCodesTable-content-innerTable",
            entitySet: "TaxCodes",
            columns: ["TaxCode", "EUCode", "Type", "Description"], // Specifies which fields are considered
            spreadsheetFileName: "TaxCodes.xlsx",
            mandatoryFields: ["TaxCode", "Type"],
            duplicateColumns: ["TaxCode"],
            hidePreview: true,
            deepDownloadConfig: {
              addKeysToExport: true,
              showOptions: false,
              filename: "TaxCodes",
            },
            showDownloadButton: true,
          },
          uniqueKeys: ["TaxCode"],
        },
        GBK: {
          spreadSheetImportOptions: {
            async: true,
            tableId: "admin::UserInfoMain--idGBKTable-content-innerTable",
            entitySet: "GBK",
            columns: ["GBKCode"], // Specifies which fields are considered
            spreadsheetFileName: "GBK.xlsx",
            mandatoryFields: ["GBKCode"],
            duplicateColumns: ["GBKCode"],
            hidePreview: true,
            deepDownloadConfig: {
              addKeysToExport: true,
              showOptions: false,
              filename: "GBK",
            },
            showDownloadButton: true,
          },
          uniqueKeys: ["GBKCode"],
        },
        DocumentTypes: {
          spreadSheetImportOptions: {
            async: true,
            tableId:
              "admin::UserInfoMain--idDocumentTypesTable-content-innerTable",
            entitySet: "DocumentTypes",
            columns: ["DocumentType", "Description"], // Specifies which fields are considered
            spreadsheetFileName: "DocumentTypes.xlsx",
            mandatoryFields: ["DocumentType"],
            duplicateColumns: ["DocumentType"],
            hidePreview: true,
            deepDownloadConfig: {
              addKeysToExport: true,
              showOptions: false,
              filename: "DocumentTypes",
            },
            showDownloadButton: true,
          },
          uniqueKeys: ["DocumentType"],
        },
        ConditionTypes: {
          spreadSheetImportOptions: {
            async: true,
            tableId:
              "admin::UserInfoMain--idConditionTypesTable-content-innerTable",
            entitySet: "ConditionTypes",
            columns: ["ConditionType", "Description"], // Specifies which fields are considered
            spreadsheetFileName: "ConditionTypes.xlsx",
            mandatoryFields: ["ConditionType"],
            duplicateColumns: ["ConditionType"],
            hidePreview: true,
            deepDownloadConfig: {
              addKeysToExport: true,
              showOptions: false,
              filename: "ConditionTypes",
            },
            showDownloadButton: true,
          },
          uniqueKeys: ["ConditionType"],
        },
        ServiceMaterials: {
          spreadSheetImportOptions: {
            async: true,
            tableId:
              "admin::UserInfoMain--idServiceMaterialsTable-content-innerTable",
            entitySet: "ServiceMaterials",
            columns: [
              "MaterialGroup",
              "ServiceNo",
              "Category",
              "CategoryDescription",
              "Description",
              "Commodity",
            ], // Specifies which fields are considered
            spreadsheetFileName: "ServiceMaterials.xlsx",
            mandatoryFields: ["MaterialGroup", "ServiceNo", "Category"],
            duplicateColumns: ["MaterialGroup"],
            hidePreview: true,
            deepDownloadConfig: {
              addKeysToExport: true,
              showOptions: false,
              filename: "ServiceMaterials",
            },
            showDownloadButton: true,
          },
          uniqueKeys: ["MaterialGroup"],
        },
        ESNService: {
          spreadSheetImportOptions: {
            async: true,
            tableId:
              "admin::UserInfoMain--idESNServiceTable-content-innerTable",
            entitySet: "ESNService",
            columns: ["ESN", "SAPShort", "Label", "Synonyms"], // Specifies which fields are considered
            spreadsheetFileName: "ESNService.xlsx",
            mandatoryFields: ["ESN"],
            duplicateColumns: ["ESN"],
            hidePreview: true,
            deepDownloadConfig: {
              addKeysToExport: true,
              showOptions: false,
              filename: "ESNService",
            },
            showDownloadButton: true,
          },
          uniqueKeys: ["ESN"],
        },

        QESMatrix: {
          spreadSheetImportOptions: {
            async: true,
            tableId: "admin::UserInfoMain--idQESMatrixTable-content-innerTable",
            entitySet: "QESMatrix",
            columns: [
              "QESCompanyCode",
              "Operator",
              "CriteriaValue",
              "ReleaseStrategy",
              "ReleaseGroup",
              "ReleaseCode",
              "AproverCategory",
              "AproverName",
              "GID",
              "QESPurchsaseOrg",
              "QuotesNO",
              "Advance",
              "SSJ",
              "Criteria2",
              "DelegationName",
              "DelegationEmail",
            ], // Specifies which fields are considered
            spreadsheetFileName: "QESMatrix.xlsx",
            mandatoryFields: ["QESCompanyCode", "QESPurchsaseOrg"],
            duplicateColumns: ["QESCompanyCode", "QESPurchsaseOrg"],
            hidePreview: true,
            deepDownloadConfig: {
              addKeysToExport: true,
              showOptions: false,
              filename: "QESMatrix",
            },
            showDownloadButton: true,
            beforeUpload: constructQESCriteria,
          },
          uniqueKeys: ["QESMatrixKey"],
        },
        POConfirmationVendor: {
          spreadSheetImportOptions: {
            async: true,
            tableId:
              "admin::UserInfoMain--idServicePOConfirmationVendorTable-content-innerTable",
            entitySet: "POConfirmationVendor",
            columns: [
              "VendorNo",
              "VendorEmail",
              "CompanyCode",
              "PurchaseOrg",
              "PlantCode",
              "ConfirmationNotification",
              "ConfirmationOverDueNotification",
              "ConfirmationNotificationFrequency",
              "DeliveryNotification",
              "DeliveryOverDueNotification",
              "DeliveryNotificationFrequency",
              "DeliveryReminderFirst",
              "DeliveryReminderSecond",
              "ConfirmationReminder",
              "ConfirmationOverDueReminder",
            ], // Specifies which fields are considered
            spreadsheetFileName: "POConfirmationVendor.xlsx",
            mandatoryFields: [
              "VendorNo",
              "CompanyCode",
              "PurchaseOrg",
              "PlantCode",
              "ConfirmationNotification",
              "ConfirmationOverDueNotification",
              "ConfirmationNotificationFrequency",
              "DeliveryNotification",
              "DeliveryOverDueNotification",
              "DeliveryNotificationFrequency",
              "DeliveryReminderFirst",
              "DeliveryReminderSecond",
              "ConfirmationReminder",
              "ConfirmationOverDueReminder",
            ],
            duplicateColumns: ["Clause", "CompanyCode"],
            hidePreview: true,
            deepDownloadConfig: {
              addKeysToExport: true,
              showOptions: false,
              filename: "Clauses",
            },
            showDownloadButton: true,
          },
          uniqueKeys: ["Clause", "CompanyCode"],
        },
        Clauses: {
          spreadSheetImportOptions: {
            async: true,
            tableId:
              "admin::UserInfoMain--idServiceClausesTable-content-innerTable",
            entitySet: "Clauses",
            columns: ["Clause", "CompanyCode", "Description"], // Specifies which fields are considered
            spreadsheetFileName: "Clauses.xlsx",
            mandatoryFields: ["Clause", "CompanyCode"],
            duplicateColumns: ["Clause"],
            hidePreview: true,
            deepDownloadConfig: {
              addKeysToExport: true,
              showOptions: false,
              filename: "Clauses",
            },
            showDownloadButton: true,
          },
          uniqueKeys: ["Clause"],
        },
      };
    },
  };
});
