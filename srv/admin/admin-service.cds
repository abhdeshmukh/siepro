using com.siemens.siepro as admin from '../../db/schema';


@requires: [
  'authenticated-user',
  'ADMIN'
]
service AdminService {

      @odata.draft.enabled
      @UI.CreateHidden   : true
      @Common.SideEffects: {TargetEntities: ['/AdminService.EntityContainer/UserInfo']}
  entity UserInfo                   as projection on admin.UserInfo

    actions {
      @Common.SideEffects: {TargetEntities: ['/AdminService.EntityContainer/UserInfo']}
      action activateOrDeActivateUser();

      @Common.SideEffects: {TargetEntities: ['/AdminService.EntityContainer/UserInfo']}
      @cds.odata.bindingparameter.collection
      action createUser(GID : String  @Common.Label: 'GID'  @mandatory  @UI.Placeholder: 'Enter GID',
                        EmailAddress : String  @Common.Label: 'Email'  @mandatory  @UI.Placeholder: 'Enter Email',
                        Department : String  @Common.Label: 'Department'  @mandatory  @UI.Placeholder: 'Enter Department',
                        MobileNumber : String  @Common.Label: 'Mobile Number'  @mandatory  @UI.Placeholder: 'Enter Mobile Number',
                        Location : String  @Common.Label: 'Location'  @mandatory  @UI.Placeholder: 'Enter Location',
                        IsActive : Boolean  @Common.Label: 'Active'  @mandatory  @UI.Placeholder: 'Select active/Inactive',
                        Domain : String  @(Common: {

      ValueList: {
        CollectionPath: 'Domains',
        Label         : 'Domain',
        Parameters    : [{
          $Type            : 'Common.ValueListParameterInOut',
          ValueListProperty: 'DomainValue',
          LocalDataProperty: Domain
        }]
      }})  @mandatory  @UI.Placeholder: 'Select Domain',
                        toUserBusinessRoles : array of String  @(
        title: 'Role',
        Common: {
          ValueListWithFixedValues: true,
          ValueList               : {
            CollectionPath: 'BusinessRoles',
            Label         : 'Role',
            Parameters    : [{
              $Type            : 'Common.ValueListParameterInOut',
              ValueListProperty: 'BusinessRole',
              LocalDataProperty: toUserBusinessRoles
            }]
          }
        }
      )  @mandatory  @UI.Placeholder: 'Select Roles',
                        toPlants : array of String  @(
        title: 'Plant',
        Common: {ValueList: {
          CollectionPath: 'Plants',
          Label         : 'Plant',
          Parameters    : [{
            $Type            : 'Common.ValueListParameterInOut',
            ValueListProperty: 'PlantCode',
            LocalDataProperty: toPlants
          }]
        }}
      )  @mandatory  @UI.Placeholder: 'Select Plants',
                        toPurchaseOrgs : array of String  @(
        title: 'Purchase Org',
        Common: {ValueList: {
          CollectionPath: 'PurchaseOrganizations',
          Label         : 'Purchase Org',
          Parameters    : [{
            $Type            : 'Common.ValueListParameterInOut',
            ValueListProperty: 'PurchaseOrg',
            LocalDataProperty: toPurchaseOrgs
          }]
        }}
      )  @mandatory  @UI.Placeholder: 'Select Purchase Org',
                        toCompanies : array of String  @(
        title: 'Company Code',
        Common: {ValueList: {
          CollectionPath: 'CompanyCodes',
          Label         : 'Company Code',
          Parameters    : [{
            $Type            : 'Common.ValueListParameterInOut',
            ValueListProperty: 'CompanyCode',
            LocalDataProperty: toCompanies
          }]
        }}
      )  @mandatory  @UI.Placeholder: 'Select Company Code',
                        toEsnData : array of String  @(
        title: 'ESN',
        Common: {ValueList: {
          CollectionPath: 'EsnData',
          Label         : 'ESN',
          Parameters    : [{
            $Type            : 'Common.ValueListParameterInOut',
            ValueListProperty: 'Esn',
            LocalDataProperty: toEsnData
          }]
        }}
      )  @mandatory  @UI.Placeholder: 'Select ESN'
      );
    };


  entity Plants                     as projection on admin.Plants;
  entity CompanyCodes               as projection on admin.CompanyCodes;
  entity EsnData                    as projection on admin.EsnData;
  entity PurchaseOrganizations      as projection on admin.PurchaseOrganizations;
  entity PurchaseGroups             as projection on admin.PurchaseGroups;
  entity GLAccounts                 as projection on admin.GLAccounts;
  entity CostCenters                as projection on admin.CostCenters;
  entity UserGLAccountMapping       as projection on admin.UserGLAccountMapping;
  entity UserCostCentreMapping      as projection on admin.UserCostCentreMapping;
  entity UserPurchaseOrgAssignments as projection on admin.UserPurchaseOrgAssignments;
  entity UserCompanyCodeAssignments as projection on admin.UserCompanyCodeAssignments;
  entity PartnerCodes               as projection on admin.PartnerCodes;
  entity PackingCodes               as projection on admin.PackingCodes;
  entity UserRolesAssignments       as projection on admin.UserRolesAssignments;
  entity UserPlantAssignments       as projection on admin.UserPlantAssignments;
  entity BusinessRoles              as projection on admin.BusinessRoles;
  entity PaymentTerms               as projection on admin.PaymentTerms;
  entity Domains                    as projection on admin.Domains;
  entity UserPoNotification         as projection on admin.UserPoNotification;
  entity ConfControl                as projection on admin.ConfControl;
  entity YAPartners                 as projection on admin.YAPartners;
  entity ShippingCodes              as projection on admin.ShippingCodes;
  entity EHS                        as projection on admin.EHS;
  entity POThreshold                as projection on admin.POThreshold;
  entity OperatorList               as projection on admin.OperatorList;
  entity TaxCodes                   as projection on admin.TaxCodes;
  entity GBK                        as projection on admin.GBK;
  entity DocumentTypes              as projection on admin.DocumentTypes;
  entity ConditionTypes             as projection on admin.ConditionTypes;
  entity ServiceMaterials           as projection on admin.ServiceMaterials;
  entity Clauses                    as projection on admin.Clauses;
  entity POConfirmationVendor       as projection on admin.POConfirmationVendor;

  entity ESNService                 as
    projection on admin.ESNService
    excluding {
      toESNData
    };

  entity QESMatrix                  as
    projection on admin.QESMatrix
    excluding {

      toPurchaseOrgs,
      toQESCompanyCode

    };

  @Common.SideEffects: {TargetEntities: ['/AdminService.EntityContainer/Plants']}
  action addPlants(PlantCode : String(10)  @Common: {Label: 'Name'}  @assert.format: '^[a-zA-Z\d]{1,}$'  @mandatory,
                   IsEnableOnBehalf : Boolean  @Common: {Label: 'On Behalf Of Supplier'}  @mandatory
  )                                                                                                                             returns Plants;

  @Common.SideEffects: {TargetEntities: ['/AdminService.EntityContainer/CompanyCodes']}
  action addCompany(CompanyCode : String(10)  @Common: {Label: 'Name'}  @assert.format: '^[a-zA-Z\d]{1,}$'  @mandatory  )       returns CompanyCodes;

  @Common.SideEffects: {TargetEntities: ['/AdminService.EntityContainer/EsnData']}
  action addESN(Esn : String(50)  @Common: {Label: 'ESN'}  @assert.format: '^[a-zA-Z\d]{1,}$'  @mandatory,
                Label : String(100) @Common: {Label: 'Label'},
                Synonyms : String(100) @Common: {Label: 'Synonyms'},
  )                                                                                                                             returns EsnData;

  @Common.SideEffects: {TargetEntities: ['/AdminService.EntityContainer/PurchaseOrganizations']}
  action addDivision(PurchaseOrg : String(10)  @Common: {Label: 'PurchaseOrg'}  @assert.format: '^[a-zA-Z\d]{1,}$'  @mandatory,
                     Threshold : Integer  @Common: {Label: 'Threshold'}  @assert.range: [
    1,
    2147483647
  ]  @mandatory
  )                                                                                                                             returns PurchaseOrganizations;

  @Common.SideEffects: {TargetEntities: ['/AdminService.EntityContainer/GLAccounts']}
  action addGLAccounts(GLAccount : String(10)  @Common: {Label: 'GLAccount'}  @assert.format: '^[a-zA-Z\d]{1,}$'  @mandatory,
                       Description : String(100) @Common: {Label: 'Description'}
  )                                                                                                                             returns GLAccounts;

  @Common.SideEffects: {TargetEntities: ['/AdminService.EntityContainer/CostCenters']}
  action addCostCenter(CostCenter : String(10)  @Common: {Label: 'CostCenter'}  @assert.format: '^[a-zA-Z\d]{1,}$'  @mandatory,
                       Description : String(100) @Common: {Label: 'Description'}
  )                                                                                                                             returns CostCenters;

  @Common.SideEffects: {TargetEntities: ['/AdminService.EntityContainer/PartnerCodes']}
  action addPartnerCodes(PartnerCode : String(10)  @Common: {Label: 'PartnerCode'}  @assert.format: '^[a-zA-Z\d]{1,}$'  @mandatory,
                         Description : String(100) @Common: {Label: 'Description'}
  )                                                                                                                             returns PartnerCodes;

  @Common.SideEffects: {TargetEntities: ['/AdminService.EntityContainer/PackingCodes']}
  action addPackingCodes(PackingCode : String(10)  @Common: {Label: 'PackingCode'}  @assert.format: '^[a-zA-Z\d]{1,}$'  @mandatory,
                         Description : String(100) @Common: {Label: 'Description'}
  )                                                                                                                             returns PackingCodes;

  @Common.SideEffects: {TargetEntities: ['/AdminService.EntityContainer/PaymentTerms']}
  action addPaymentTerms(PaymentTermskey : String(10)
  @Common: {Label: '{i18n>PaymentTermskey}'}
  @assert.format: '^[a-zA-Z\d]{1,}$'
  @mandatory,
                         DayLimit : String
  @Common: {Label: '{i18n>DayLimit}'},
                         Description : String(100)
  @Common: {Label: '{i18n>Description}'},

                         PaymentTermExplanation : String
  @Common: {Label: '{i18n>PaymentTermExplanation}'},
                         CashDiscount1Days : Decimal
  @Common: {Label: '{i18n>CashDiscountDay1}'},
                         CashDiscount1Percent : Decimal
  @Common: {Label: '{i18n>DiscPercent11}'},
                         CashDiscount2Days : Decimal
  @Common: {Label: '{i18n>CashDiscountDay2}'},
                         CashDiscount2Percent : Decimal
  @Common: {Label: '{i18n>DiscPercent11}'},
                         NetPaymentDays : Decimal
  @Common: {Label: '{i18n>DaysNet}'}
  )                                                                                                                             returns PaymentTerms;

  @Common.SideEffects: {TargetEntities: ['/AdminService.EntityContainer/ConfControl']}
  action addConfControl(ConfControlKey : String(10)  @Common: {Label: 'Conf Control key'}  @assert.format: '^[a-zA-Z\d]{1,}$'  @mandatory,
                        Description : String(100) @Common: {Label: 'Description'}
  )                                                                                                                             returns ConfControl;

  @Common.SideEffects: {TargetEntities: ['/AdminService.EntityContainer/YAPartners']}
  action addYAPartners(YACode : String(10)  @Common: {Label: 'YAPartnerkey'}  @assert.format: '^[a-zA-Z\d]{1,}$'  @mandatory  ) returns YAPartners;

  @Common.SideEffects: {TargetEntities: ['/AdminService.EntityContainer/ShippingCodes']}
  action addShippingCodes(ShippingCode : String(10)  @Common: {Label: 'ShippingCode'}  @assert.format: '^[a-zA-Z\d]{1,}$'  @mandatory,
                          Description : String(100) @Common: {Label: 'Description'}
  )                                                                                                                             returns ShippingCodes;


  @Common.SideEffects: {TargetEntities: ['/AdminService.EntityContainer/EHS']}
  action addEHS(VendorCode : String(10)  @Common: {Label: 'EHSCode'}  @assert.format: '^[a-zA-Z\d]{1,}$'  @mandatory,
                VendorName : String(50) @Common: {Label: 'Vendor Name'},
                SumNetOrderValue : Decimal(12, 2) @Common: {Label: 'Sum Net Order Value'},
                ServiceLevel : String(50) @Common: {Label: 'Service Level'},
                VendorCategory : String(50) @Common: {Label: 'Vendor Category'},
                CategoryAC : String(50) @Common: {Label: 'Category AC'},
                Remarks : String(50) @Common: {Label: 'Remarks'},
                EHSScore : Int16  @Common: {Label: 'EHS Score'}  @assert.range: [
    0,
    10
  ]  @mandatory,
                LastEvalDate : DateTime  @Common: {Label: 'Last Eval Date'}  @mandatory,
                EvalDueDate : DateTime  @Common: {Label: 'Eval Due Date'}  @mandatory,
                Location : String(50) @Common: {Label: 'Location'},
                EHSReviewComments : String(50) @Common: {Label: 'EHS Review Comments'},
                TeamComments : String(50) @Common: {Label: 'Team Comments'},
                OpenPO : Boolean  @Common: {Label: 'Open PO'}  @mandatory,
                SCMFEComments : String(50) @Common: {Label: 'SCM FE Comments'}
  )                                                                                                                             returns EHS;

  @cds.autoexpose
  type Operator : String enum {
    GreaterThan = '>';
    LessThan = '<';
    EqualTo = '=';
    NotEqualTo = '!=';
    GreaterThanOrEqualTo = '>=';
    LessThanOrEqualTo = '<='
  }


  @Common.SideEffects: {TargetEntities: ['/AdminService.EntityContainer/POThreshold']}
  action addPOThreshold(Strat : String(10)  @Common: {Label: 'Strat'}  @assert.format: '^[a-zA-Z\d]{1,}$'  @mandatory,
                        Code1 : String(10) @Common: {Label: 'Code1'},
                        Code2 : String(10) @Common: {Label: 'Code2'},
                        Code3 : String(10) @Common: {Label: 'Code3'},
                        Code4 : String(10) @Common: {Label: 'Code4'},
                        Code5 : String(10) @Common: {Label: 'Code5'},
                        Code6 : String(10) @Common: {Label: 'Code6'},
                        Code7 : String(10) @Common: {Label: 'Code7'},
                        Code8 : String(10) @Common: {Label: 'Code8'},
                        Group : String(10) @Common: {Label: 'Group'},
                        ReleaseStrategy : String(10) @Common: {Label: 'Release Strategy'},
                        ThresholdValueLeast : String  @Common: {Label: 'Threshold Value Least'}  @assert.format: '^\d{0,10}$',
                        ThresholdValueMost : String  @Common: {Label: 'Threshold Value Most'}  @assert.format: '^\d{0,10}$',
                        Operator : String @(
    title: 'Operator',
    Common: {
      ValueListWithFixedValues: true,
      ValueList               : {
        CollectionPath: 'OperatorList',
        Label         : 'Operator',
        Parameters    : [{
          $Type            : 'Common.ValueListParameterInOut',
          ValueListProperty: 'OperatorValue',
          LocalDataProperty: Operator
        }]
      }
    }
  ),
                        Value : String  @Common: {Label: 'Value'}  @assert.format: '^\d{0,10}$'
  )                                                                                                                             returns POThreshold;


  @Common.SideEffects: {TargetEntities: ['/AdminService.EntityContainer/TaxCodes']}
  action addTaxCodes(TaxCode : String(10)  @Common: {Label: 'Tax Code'}  @assert.format: '^[a-zA-Z\d]{1,}$'  @mandatory,
                     EUCode : String(10) @Common: {Label: 'EU Code'},
                     Type : String(1)  @Common: {Label: 'Type'}  @mandatory,
                     Description : String(100) @Common: {Label: 'Description'},
  )                                                                                                                             returns TaxCodes;

  @Common.SideEffects: {TargetEntities: ['/AdminService.EntityContainer/GBK']}
  action addGBK(GBKCode : String(10)  @Common: {Label: 'GBK Code'}  @assert.format: '^[a-zA-Z\d]{1,}$'  @mandatory  )           returns GBK;

  @Common.SideEffects: {TargetEntities: ['/AdminService.EntityContainer/DocumentTypes']}
  action addDocumentTypes(DocumentType : String(10)  @Common: {Label: 'Document Type'}  @assert.format: '^[a-zA-Z\d]{1,}$'  @mandatory,
                          Description : String(100) @Common: {Label: 'Description'},
  )                                                                                                                             returns DocumentTypes;

  @Common.SideEffects: {TargetEntities: ['/AdminService.EntityContainer/ConditionTypes']}
  action addConditionTypes(ConditionType : String(10)  @Common: {Label: 'Condition Type'}  @assert.format: '^[a-zA-Z\d]{1,}$'  @mandatory,
                           Description : String(100) @Common: {Label: 'Description'},
  )                                                                                                                             returns ConditionTypes;

  @Common.SideEffects: {TargetEntities: ['/AdminService.EntityContainer/ESNService']}
  action addESNService(ESN : String  @(Common: {
    ValueListWithFixedValues: true,
    ValueList               : {
      CollectionPath: 'EsnData',
      Label         : 'ESN Service',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        ValueListProperty: 'Esn',
        LocalDataProperty: ESN
      }]
    }
  })  @mandatory  @UI.Placeholder: 'Select A ESN',
                       SAPShort : String(10)  @Common: {Label: 'SAP Short'}  @assert.format: '^$|^[ a-zA-Z\d]{1,}$'  @UI.Placeholder: 'SAP Short',
                       Label : String(100)  @Common: {Label: 'Label'}  @assert.format: '^$|^[ a-zA-Z\d]{1,}$'  @UI.Placeholder: 'Label',
                       Synonyms : String(100)  @Common: {Label: 'Synonyms'}  @assert.format: '^$|^[ a-zA-Z\d]{1,}$'  @UI.Placeholder: 'Synonyms',
  )                                                                                                                             returns ESNService;

  @Common.SideEffects: {TargetEntities: ['/AdminService.EntityContainer/QESMatrix']}
  action addQESMatrix(QESCompanyCode : String  @(Common: {
    ValueListWithFixedValues: true,
    ValueList               : {
      CollectionPath: 'CompanyCodes',
      Label         : 'Company Code',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        ValueListProperty: 'CompanyCode',
        LocalDataProperty: QESCompanyCode
      }]
    }
  })  @mandatory  @UI.Placeholder: 'Select A Company Code',
                      Operator : String  @(
    title: 'Operator',
    Common: {
      ValueListWithFixedValues: true,
      ValueList               : {
        CollectionPath: 'OperatorList',
        Label         : 'Operator',
        Parameters    : [{
          $Type            : 'Common.ValueListParameterInOut',
          ValueListProperty: 'OperatorValue',
          LocalDataProperty: Operator
        }]
      }
    }
  )  @UI.Placeholder: 'Select Operator',
                      CriteriaValue : Int16  @Common: {Label: 'Criteria Value'}  @assert.range: [
    1,
    2147483647
  ],
                      ReleaseStrategy : String(10)  @Common: {Label: 'Release Strategy'}  @assert.format: '^$|^[ a-zA-Z\d]{1,}$'  @UI.Placeholder: 'Release Strategy',
                      ReleaseGroup : String(10)  @Common: {Label: 'Release Group'}  @assert.format: '^$|^[ a-zA-Z\d]{1,}$'  @UI.Placeholder: 'Release Group',
                      ReleaseCode : String(10)  @Common: {Label: 'Release Code'}  @assert.format: '^$|^[ a-zA-Z\d]{1,}$'  @UI.Placeholder: 'Release Code',
                      AproverCategory : String(10)  @Common: {Label: 'Aprover Category'}  @assert.format: '^$|^[ a-zA-Z\d]{1,}$',
                      AproverName : String(10)  @Common: {Label: 'Aprover Name'}  @assert.format: '^$|^[ a-zA-Z\d]{1,}$',
                      GID : String(10)  @Common: {Label: 'GID'}  @assert.format: '^$|^[ a-zA-Z\d]{1,}$',
                      QESPurchsaseOrg : String(10)  @(Common: {
    ValueListWithFixedValues: true,
    ValueList               : {
      CollectionPath: 'PurchaseOrganizations',
      Label         : 'Purchase Organizations',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        ValueListProperty: 'PurchaseOrg',
        LocalDataProperty: QESPurchsaseOrg
      }]
    }
  })  @mandatory  @UI.Placeholder: 'Select A Purchase Organization',
                      QuotesNO : Int16  @Common: {Label: 'Quotes NO'}  @assert.range: [
    1,
    2147483647
  ],
                      Advance : Boolean @Common: {Label: 'Advance'},
                      SSJ : Boolean @Common: {Label: 'SSJ'},
                      Criteria2 : String(50)  @Common: {Label: 'Criteria 2'}  @assert.format: '^$|^[ a-zA-Z\d]{1,}$'  @UI.Placeholder: 'Criteria 2',
                      DelegationName : String(50)  @Common: {Label: 'Delegation Name'}  @assert.format: '^$|^[ a-zA-Z\d]{1,}$'  @UI.Placeholder: 'Delegation Name',
                      DelegationEmail : String(50)  @Common: {Label: 'Delegation Email'}  @UI.Placeholder: 'Delegation Email'


  )                                                                                                                             returns QESMatrix;

  @Common.SideEffects: {TargetEntities: ['/AdminService.EntityContainer/ServiceMaterials']}
  action addServiceMaterials(MaterialGroup : String(10)  @Common: {Label: 'Material Group', }  @assert.format: '^[a-zA-Z\d]{1,}$'  @mandatory,
                             ServiceNo : String(10)  @Common: {Label: 'Service No', }  @assert.format: '^[a-zA-Z\d]{1,}$'  @mandatory,
                             Category : String(10)  @Common: {Label: 'Category', }  @assert.format: '^[a-zA-Z\d]{1,}$'  @mandatory,
                             CategoryDescription : String(100) @Common: {Label: 'Category Description', },
                             Description : String(100) @Common: {Label: 'Description', },
                             Commodity : String(100) @Common: {Label: 'Commodity', },
  )                                                                                                                             returns ServiceMaterials;

  @Common.SideEffects: {TargetEntities: ['/AdminService.EntityContainer/Clauses']}
  action addClauses(Clause : String(10)  @assert.format: '^[a-zA-Z\d]{1,}$'  @mandatory,
                    CompanyCode : String  @(
    title: 'Company Code',
    Common: {
      ValueListWithFixedValues: true,
      ValueList               : {
        CollectionPath: 'CompanyCodes',
        Label         : 'Company Code',
        Parameters    : [{
          $Type            : 'Common.ValueListParameterInOut',
          ValueListProperty: 'CompanyCode',
          LocalDataProperty: CompanyCode
        }]
      }
    }
  )  @UI.Placeholder: 'Select Company Code'  @mandatory,
                    Description : String(100))                                                                                  returns Clauses;

  @Common.SideEffects: {TargetEntities: ['/AdminService.EntityContainer/POConfirmationVendor']}
  action addPOConfirmationVendor(VendorNo : String(10)  @Common: {Label: 'Vendor Number'}  @assert.format: '^[\d]{1,}$'  @mandatory,
                                 VendorEmail : String(50) @Common: {Label: 'Vendor Email'},
                                 CompanyCode : String  @(
    title: 'Company Code',
    Common: {
      ValueListWithFixedValues: true,
      ValueList               : {
        CollectionPath: 'CompanyCodes',
        Label         : 'Company Code',
        Parameters    : [{
          $Type            : 'Common.ValueListParameterInOut',
          ValueListProperty: 'CompanyCode',
          LocalDataProperty: CompanyCode
        }]
      }
    }
  )  @UI.Placeholder: 'Select Company Code'  @mandatory,
                                 PurchaseOrg : String  @(
    title: 'Purchase Organizations',
    Common: {
      ValueListWithFixedValues: true,
      ValueList               : {
        CollectionPath: 'PurchaseOrganizations',
        Label         : 'Purchase Organizations',
        Parameters    : [{
          $Type            : 'Common.ValueListParameterInOut',
          ValueListProperty: 'PurchaseOrg',
          LocalDataProperty: PurchaseOrg
        }]
      }
    }
  )  @UI.Placeholder: 'Select Purchase Organiztion'  @mandatory,
                                 PlantCode : String  @(
    title: 'Plant Code',
    Common: {
      ValueListWithFixedValues: true,
      ValueList               : {
        CollectionPath: 'Plants',
        Label         : 'Plant Code',
        Parameters    : [{
          $Type            : 'Common.ValueListParameterInOut',
          ValueListProperty: 'PlantCode',
          LocalDataProperty: PlantCode
        }]
      }
    }
  )  @UI.Placeholder: 'Select Plant Code'  @mandatory,
                                 ConfirmationNotification : Boolean  @mandatory  @UI.ParameterDefaultValue: true,
                                 ConfirmationOverDueNotification : Boolean  @mandatory  @UI.ParameterDefaultValue: true,
                                 ConfirmationNotificationFrequency : POConfirmationVendor : ConfirmationNotificationFrequency @mandatory,
                                 DeliveryNotification : Boolean  @mandatory  @UI.ParameterDefaultValue: true,
                                 DeliveryOverDueNotification : Boolean  @mandatory  @UI.ParameterDefaultValue: true,
                                 DeliveryNotificationFrequency : POConfirmationVendor     : DeliveryNotificationFrequency @mandatory,
                                 DeliveryReminderFirst : Integer  @mandatory  @assert.range: [
    0,
    100
  ]  @UI.ParameterDefaultValue: 1,
                                 DeliveryReminderSecond : Integer  @mandatory  @assert.range: [
    0,
    100
  ]  @UI.ParameterDefaultValue: 1,
                                 ConfirmationReminder : Integer  @mandatory  @assert.range: [
    0,
    100
  ]  @UI.ParameterDefaultValue: 1,
                                 ConfirmationOverDueReminder : Integer  @mandatory  @assert.range: [
    0,
    100
  ]  @UI.ParameterDefaultValue: 1
  )                                                                                                                             returns POConfirmationVendor;

}
