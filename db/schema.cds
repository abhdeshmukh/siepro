namespace com.siemens.siepro;


using {
  Currency,
  managed,
  cuid
} from '@sap/cds/common';

using com.siemens.siepro as purchase from './purchaserequest.schema';

@cds.autoexpose
entity UserInfo : managed {
  key     GID                      : String;
  key     IsActive                 : Boolean;
          ID                       : String                @UI.Hidden;
          Department               : String;
          MobileNumber             : String;
          Location                 : String;
          EmailAddress             : String;
          Domain                   : String;
          toUserBusinessRoles      : Composition of many UserRolesAssignments
                                       on toUserBusinessRoles.GID = $self.GID;
          toPlants                 : Composition of many UserPlantAssignments
                                       on toPlants.GID = $self.GID;
          toPurchaseOrgs           : Composition of many UserPurchaseOrgAssignments
                                       on toPurchaseOrgs.GID = $self.GID;
          toCompanies              : Composition of many UserCompanyCodeAssignments
                                       on toCompanies.GID = $self.GID;
          toEsnData                : Composition of many UserEsnAssignments
                                       on toEsnData.GID = $self.GID;
          toBuyerAdditionalInfo    : BuyerAdditionalData;
          ExcelFileUploadFields    : UploadOnly;
          toGLAccounts             : Composition of many UserGLAccountMapping
                                       on toGLAccounts.GID = $self.GID;
          toCostCenters            : Composition of many UserCostCentreMapping
                                       on toCostCenters.GID = $self.GID;
          toUserPoNotification     : Association to UserPoNotification
                                       on toUserPoNotification.GID = $self.GID;
          toPurchaseRequestDetails : Composition of many purchase.PurchaseRequestDetails
                                       on toPurchaseRequestDetails.toUserInfo = $self;
          toAddress                : Association to Address;

          @Core.Computed: false
  virtual FieldVisibility          : Boolean default false @UI.Hidden: true;
}

entity IFAbuttonentity {
  key ID              : UUID;
      isButtonEnabled : Boolean;
}

@cds.autoexpose
entity Address : managed, cuid {
  PostalCode           : String;
  State                : String;
  DeliveryAddressName  : String;
  DeliveryAddressName1 : String;
  StreetOrHouseNo      : String;
  District             : String;
  City                 : String;
  Country              : String;
  Region               : String;
  DeliveryAddressTitle : String;
  toUserInfo           : Association to UserInfo;
}

type UploadOnly {
  BusinessRoles         : String;
  Plants                : String;
  CompanyCodes          : String;
  PurchaseOrganizations : String;
  EsnData               : String;
}


entity Domains {
  key DomainValue : String(50);
      Label       : String(100);
}

type BuyerAdditionalData {
  DirectOrIndirect : String;
  ThresholdFrom    : Integer;
  ThresholdTo      : Integer;
  Currency         : Currency;
  ProductCategory  : String;
  Commodity        : String;
}


entity UserEsnAssignments : managed {
  key GID       : String;
  key Esn       : String;
      toEsnData : Association to EsnData
                    on toEsnData.Esn = $self.Esn;

}

@cds.autoexpose
entity UserPurchaseOrgAssignments : managed {
  key GID            : String;
  key PurchaseOrg    : String;
      toPurchaseOrgs : Association to PurchaseOrganizations
                         on toPurchaseOrgs.PurchaseOrg = $self.PurchaseOrg;
}


@cds.autoexpose
entity UserCompanyCodeAssignments : managed {
  key GID         : String;
  key CompanyCode : String;
      toCompanies : Association to CompanyCodes
                      on toCompanies.CompanyCode = $self.CompanyCode;
}

@cds.autoexpose
entity UserPlantAssignments : managed {
  key GID      : String;
  key Plant    : String;
      toPlants : Association to Plants
                   on toPlants.PlantCode = $self.Plant;
}

@cds.autoexpose
entity UserRolesAssignments : managed {
  key GID                 : String;
  key BusinessRole        : String;
      toUserBusinessRoles : Association to BusinessRoles
                              on toUserBusinessRoles.BusinessRole = $self.BusinessRole;
}


@cds.autoexpose
entity BusinessRoles {
  key BusinessRole : String;
}


@cds.autoexpose
@assert.unique: {UniqueEsn: [Esn]}
entity EsnData {
  key Esn      : String(50);
      Label    : String(100);
      Synonyms : String(100);
}


@cds.autoexpose
entity CompanyCodes {
  key CompanyCode : String(10);
}


@cds.autoexpose
@assert.unique: {UniquePlant: [PlantCode]}
entity Plants {
  key PlantCode        : String(10);
      IsEnableOnBehalf : Boolean;
}


@cds.autoexpose
entity PurchaseOrganizations {
  key PurchaseOrg : String(10);
      Threshold   : Integer;
}

@cds.autoexpose
entity PurchaseGroups {
  key PurchaseGrp : String(10);

}


@cds.autoexpose
entity GLAccounts {
  key GLAccount   : String(10);
      Description : String(100);
}


@cds.autoexpose
entity CostCenters {
  key CostCenter  : String(10);
      Description : String(100);
}

entity UserGLAccountMapping : managed {
  key GID         : String;
  key GLAccount   : String;
      toGLAccount : Association to GLAccounts
                      on toGLAccount.GLAccount = $self.GLAccount;
}

entity UserCostCentreMapping : managed {
  key GID          : String;
  key CostCenter   : String;
      toCostCenter : Association to CostCenters
                       on toCostCenter.CostCenter = $self.CostCenter;
}

entity PartnerCodes {
  key PartnerCode : String(10);
      Description : String(100)
}

@cds.autoexpose
entity PackingCodes {
  key PackingCode : String(10);
      Description : String(100);
}

@cds.autoexpose
entity PaymentTerms {
  key PaymentTermskey        : String(10);
      DayLimit               : String;
      Description            : String(100);
      PaymentTermExplanation : String;
      CashDiscount1Days      : Decimal(3) default 0;
      CashDiscount1Percent   : Decimal(5, 3) default 0;
      CashDiscount2Days      : Decimal(3) default 0;
      CashDiscount2Percent   : Decimal(5, 3) default 0;
      NetPaymentDays         : Decimal(3);
}


@cds.autoexpose
entity UserPoNotification : cuid, managed {
  key GID                       : String;
      CompanyCode               : String;
      PurchaseOrganization      : String;
      IsEnableDelivery          : Boolean;
      IsEnableConfirmation      : Boolean;
      IsEnableConfirmOverDue    : Boolean;
      IsEnableDeliverOverDue    : Boolean;
      SendDeliveryFrequency     : String;
      SendConfirmationFrequency : String;
      DeliveryReminderFirst     : Integer;
      DeliveryReminderSecond    : Integer;
      ConfirmaReminder          : Integer;
      ConfirmOverDueReminder    : Integer;
      VendorNumber              : String;
      PlantCode                 : String;
      VendorEmails              : String;
      toUserInfo                : Association to UserInfo;


}

entity ConfControl {
  key ConfControlKey : String(10);
      Description    : String(100);
}

entity YAPartners {
  key YACode : String(10);
}

entity ShippingCodes {
  key ShippingCode : String(10);
      Description  : String(100);
}


entity EHS {
  key VendorCode        : String(10);
      VendorName        : String(50);
      SumNetOrderValue  : Decimal(12, 2);
      ServiceLevel      : String(50);
      VendorCategory    : String(50);
      CategoryAC        : String(50);
      Remarks           : String(50);
      EHSScore          : Int16;
      LastEvalDate      : DateTime;
      EvalDueDate       : DateTime;
      Location          : String(50);
      EHSReviewComments : String(50);
      TeamComments      : String(50);
      OpenPO            : Boolean;
      SCMFEComments     : String(50);
}

@cds.autoexpose
entity OperatorList {
  key OperatorValue : String;
      Label         : String;
}


entity POThreshold {
  key Strat               : String(10);
      Code1               : String(10);
      Code2               : String(10);
      Code3               : String(10);
      Code4               : String(10);
      Code5               : String(10);
      Code6               : String(10);
      Code7               : String(10);
      Code8               : String(10);
      Group               : String(10);
      ReleaseStrategy     : String(10);
      ThresholdValueLeast : Int16;
      ThresholdValueMost  : Int16;
      Operator            : String(10);
      Value               : String(10);
      ThresholdValue      : String = ThresholdValueLeast || ThresholdValueMost || ' ' || Operator || ' ' || Value;

}

entity TaxCodes {
  key TaxCode     : String(10);
      EUCode      : String(10);
      Type        : String(1);
      Description : String(100);
}

entity GBK {
  key GBKCode : String(10);
}

entity DocumentTypes {
  key DocumentType : String(10);
      Description  : String(100);
}

entity ConditionTypes {
  key ConditionType : String(10);
      Description   : String(100);
}

@cds.autoexpose
entity ServiceMaterials {
  key MaterialGroup       : String(100);
      ServiceNo           : String(10);
      Category            : String(10);
      CategoryDescription : String(100);
      Description         : String(100);
      Commodity           : String(100);
}


entity ESNService {
  key ESN       : String(50);
      toESNData : Association to EsnData
                    on toESNData.Esn = $self.ESN;
      SAPShort  : String(20);
      Label     : String(100);
      Synonyms  : String(100);
}


entity QESMatrix {
  key QESCompanyCode   : String(10);
      toQESCompanyCode : Association to CompanyCodes
                           on toQESCompanyCode.CompanyCode = $self.QESCompanyCode;
      Operator         : String(10);
      CriteriaValue    : Int16;
      QESCriteria      : String = Operator || ' ' || CriteriaValue;
      ReleaseStrategy  : String(10);
      ReleaseGroup     : String(10);
      ReleaseCode      : String(10);
      AproverCategory  : String(10);
      AproverName      : String(10);
      GID              : String(10);
      QESPurchsaseOrg  : String(10);
      toPurchaseOrgs   : Association to PurchaseOrganizations
                           on toPurchaseOrgs.PurchaseOrg = $self.QESPurchsaseOrg;
      QuotesNO         : Int16;
      Advance          : Boolean;
      SSJ              : Boolean;
      Criteria2        : String(50);
      DelegationName   : String(50);
      DelegationEmail  : String(50);


}


entity Clauses {
  key Clause        : String(10);
      CompanyCode   : String;
      toCompanyCode : Association to CompanyCodes
                        on toCompanyCode.CompanyCode = $self.CompanyCode;
      Description   : String(100);
}

entity POConfirmationVendor {
  key VendorNo                          : String(10);
      VendorEmail                       : String(50);
  key CompanyCode                       : String;
      toCompanyCode                     : Association to CompanyCodes
                                            on toCompanyCode.CompanyCode = $self.CompanyCode;
      PurchaseOrg                       : String;
      toPurchaseOrgs                    : Association to PurchaseOrganizations
                                            on toPurchaseOrgs.PurchaseOrg = $self.PurchaseOrg;
      PlantCode                         : String;
      toPlantCode                       : Association to Plants
                                            on toPlantCode.PlantCode = $self.PlantCode;
      ConfirmationNotification          : Boolean;
      ConfirmationOverDueNotification   : Boolean;
      ConfirmationNotificationFrequency : String @assert.range enum {
        DAILY;
        WEEKLY;
      };
      DeliveryNotification              : Boolean;
      DeliveryOverDueNotification       : Boolean;
      DeliveryNotificationFrequency     : String @assert.range enum {
        DAILY;
        WEEKLY;
      };
      DeliveryReminderFirst             : Integer;
      DeliveryReminderSecond            : Integer;
      ConfirmationReminder              : Integer;
      ConfirmationOverDueReminder       : Integer;
}
