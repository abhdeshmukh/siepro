using AdminService as service from '../../srv/admin/admin-service';

annotate service.UserInfo with @(
  UI.LineItem                  : [
    {
      $Type: 'UI.DataField',
      Value: GID,
      Label: '{i18n>Gid}',
    },
    {
      $Type: 'UI.DataField',
      Value: EmailAddress,
      Label: '{i18n>EmailId}',
    },
    {
      $Type: 'UI.DataField',
      Value: toUserBusinessRoles.BusinessRole,
      Label: '{i18n>Role}',
    },
    {
      $Type: 'UI.DataField',
      Value: Location,
      Label: '{i18n>Location}',
    },
    {
      $Type: 'UI.DataField',
      Value: toPlants.Plant,
      Label: '{i18n>Plants}',
    },
    {
      $Type: 'UI.DataField',
      Value: toCompanies.CompanyCode,
      Label: '{i18n>CompanyCode}',
    },
    {
      $Type: 'UI.DataField',
      Value: toBuyerAdditionalInfo.Currency_code,
    },
    {
      $Type: 'UI.DataField',
      Value: toBuyerAdditionalInfo_ThresholdFrom,
      Label: '{i18n>ThresholdFrom}',
    },
    {
      $Type: 'UI.DataField',
      Value: toBuyerAdditionalInfo_ThresholdTo,
      Label: '{i18n>ThresholdTo}',
    },
    {
      $Type: 'UI.DataField',
      Value: toPurchaseOrgs.PurchaseOrg,
      Label: '{i18n>Division}',
    },
    {
      $Type: 'UI.DataField',
      Value: toBuyerAdditionalInfo_Commodity,
      Label: '{i18n>Commodity}',
    },
    {
      $Type: 'UI.DataField',
      Value: toBuyerAdditionalInfo_DirectOrIndirect,
      Label: '{i18n>Imdm}',
    },
    {
      $Type: 'UI.DataField',
      Value: IsActive,
      Label: '{i18n>Active}',
    },
    {
      $Type : 'UI.DataFieldForAction',
      Action: 'AdminService.createUser',
      Label : '{i18n>Create}',
    },
    {
      $Type : 'UI.DataFieldForAction',
      Action: 'AdminService.activateOrDeActivateUser',
      Label : '{i18n>Activate/Deactivate}'
    }
  ],
  UI.Facets                    : [{
    $Type : 'UI.ReferenceFacet',
    Label : 'Details',
    ID    : 'details',
    Target: '@UI.FieldGroup#details',
  }, ],
  UI.FieldGroup #details       : {
    $Type: 'UI.FieldGroupType',
    Data : [
      {
        $Type: 'UI.DataField',
        Value: GID,
        Label: '{i18n>Gid}',
        ![@UI.Hidden],
      },
      {
        $Type: 'UI.DataField',
        Value: Location,
        Label: '{i18n>Location}',
      },


      {
        $Type: 'UI.DataField',
        Value: IsActive,
        Label: '{i18n>Active}',
      },
      {
        $Type: 'UI.DataField',
        Value: Department,
        Label: '{i18n>Department}',
      },
      {
        $Type: 'UI.DataField',
        Value: Domain,
        Label: '{i18n>Domain}',
      },

      {
        $Type: 'UI.DataField',
        Value: MobileNumber,
        Label: '{i18n>MobileNumber}',
      },
      {
        $Type: 'UI.DataField',
        Value: EmailAddress,
        Label: '{i18n>UserEmail}',
        ![@UI.Hidden],
      },
      {
        $Type: 'UI.DataField',
        Value: toCompanies.CompanyCode,
        Label: '{i18n>CompanyCode}',
      },
      {
        $Type: 'UI.DataField',
        Value: toEsnData.Esn,
        Label: '{i18n>Esn}',
      },
      {
        $Type: 'UI.DataField',
        Value: toPlants.Plant,
        Label: '{i18n>PlantCode}',
      },
      {
        $Type: 'UI.DataField',
        Value: toPurchaseOrgs.PurchaseOrg,
        Label: '{i18n>PurchaseOrg}',
      },
      {
        $Type: 'UI.DataField',
        Value: toBuyerAdditionalInfo_Commodity,
        Label: '{i18n>Commodity}',
      },
      {
        $Type: 'UI.DataField',
        Value: toBuyerAdditionalInfo_Currency_code,
        Label: '{i18n>Currency}',
      },
      {
        $Type: 'UI.DataField',
        Value: toBuyerAdditionalInfo_DirectOrIndirect,
        Label: '{i18n>DirectOrIndirect}',
      },
      {
        $Type: 'UI.DataField',
        Value: toBuyerAdditionalInfo_ThresholdFrom,
        Label: '{i18n>ThresholdFrom}',
      },
      {
        $Type: 'UI.DataField',
        Value: toBuyerAdditionalInfo_ThresholdTo,
        Label: '{i18n>ThresholdTo}',
      },
      {
        $Type: 'UI.DataField',
        Value: createdAt,
      },
      {
        $Type: 'UI.DataField',
        Value: createdBy,
      },
      {
        $Type: 'UI.DataField',
        Value: modifiedAt,
      },
      {
        $Type: 'UI.DataField',
        Value: modifiedBy,
      },
      {
        $Type     : 'UI.DataField',
        Value     : toGLAccounts.GLAccount,
        Label     : '{i18n>GLAccount}',
        @UI.Hidden: FieldVisibility,
      },
      {
        $Type     : 'UI.DataField',
        Value     : toCostCenters.CostCenter,
        Label     : '{i18n>CostCenter}',
        @UI.Hidden: FieldVisibility,

      },
      {
        $Type: 'UI.DataField',
        Value: toUserBusinessRoles.BusinessRole,
        Label: 'Roles'
      }
    ]
  },

  UI.DeleteHidden              : true,
  UI.DataPoint #location       : {
    $Type: 'UI.DataPointType',
    Value: Location,
    Title: '{i18n>Location}',
  },

  UI.HeaderFacets              : [
    {
      $Type : 'UI.ReferenceFacet',
      ID    : 'GID',
      Target: '@UI.DataPoint#GID',
    },
    {
      $Type : 'UI.ReferenceFacet',
      Label : '{i18n>Attributes}',
      ID    : 'i18nAttributes',
      Target: '@UI.FieldGroup#i18nAttributes',
    },
  ],
  UI.HeaderInfo                : {
    $Type         : 'UI.HeaderInfoType',
    TypeName      : 'object page',
    TypeNamePlural: 'user info',

    Description   : {
      $Type: 'UI.DataField',
      Value: EmailAddress,
    },
    TypeImageUrl  : 'REPLACE_WITH_TYPEIMAGE_PATH',
    ImageUrl      : 'REPLACE_WITH_IMAGE_URL_PATH',
  },
  UI.FieldGroup #form          : {
    $Type: 'UI.FieldGroupType',
    Data : [

      {
        $Type: 'UI.DataField',
        Value: GID,
        Label: 'GID',
      },
      {
        $Type: 'UI.DataField',
        Value: IsActive,
        Label: 'active',
      },
    ],
  },

  UI.FieldGroup #new           : {
    $Type: 'UI.FieldGroupType',
    Data : [],
  },
  UI.DataPoint #GID            : {
    $Type: 'UI.DataPointType',
    Value: GID,
    Title: 'GID',
  },
  UI.FieldGroup #i18nAttributes: {
    $Type: 'UI.FieldGroupType',
    Data : [
      {
        $Type: 'UI.DataField',
        Value: createdAt,
      },
      {
        $Type: 'UI.DataField',
        Value: createdBy,
      },
      {
        $Type: 'UI.DataField',
        Value: EmailAddress,
        Label: '{i18n>Email}',
      },
      {
        $Type: 'UI.DataField',
        Value: MobileNumber,
        Label: '{i18n>Mobile}',
      },
      {
        $Type: 'UI.DataField',
        Value: Location,
        Label: '{i18n>Location}',
      },
      {
        $Type: 'UI.DataField',
        Value: IsActive,
        Label: 'IsActive',
      },

    ],
  },

  UI.SelectionVariant #active  : {
    $Type        : 'UI.SelectionVariantType',
    Text         : 'Active Users',
    SelectOptions: [{
      $Type       : 'UI.SelectOptionType',
      PropertyName: IsActive,
      Ranges      : [{
        $Type : 'UI.SelectionRangeType',
        Sign  : #I,
        Option: #EQ,
        Low   : true,
      }, ],
    }, ],
  },
  UI.SelectionVariant #inactive: {
    $Type        : 'UI.SelectionVariantType',
    Text         : 'Inactive Users',
    SelectOptions: [{
      $Type       : 'UI.SelectOptionType',
      PropertyName: IsActive,
      Ranges      : [{
        $Type : 'UI.SelectionRangeType',
        Sign  : #I,
        Option: #EQ,
        Low   : false,
      }, ],
    }, ],
  }
);

annotate service.UserPlantAssignments with {
  Plant @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'Plants',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: Plant,
        ValueListProperty: 'PlantCode',
      }, ],
      Label         : 'Plant',
    },
    Common.ValueListWithFixedValues: true
  )
};

annotate service.UserCompanyCodeAssignments with {
  CompanyCode @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'CompanyCodes',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: CompanyCode,
        ValueListProperty: 'CompanyCode',
      }, ],
      Label         : 'company code',
    },
    Common.ValueListWithFixedValues: false,
  )
};

annotate service.UserEsnAssignments with {
  Esn @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'EsnData',
      Parameters    : [
        {
          $Type            : 'Common.ValueListParameterInOut',
          LocalDataProperty: Esn,
          ValueListProperty: 'Esn',
        },
        {
          $Type            : 'Common.ValueListParameterDisplayOnly',
          ValueListProperty: 'Label'
        }
      ],
      Label         : 'ESN',

    },
    Common.ValueListWithFixedValues: false
  )
};

annotate service.UserPurchaseOrgAssignments with {
  PurchaseOrg @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'PurchaseOrganizations',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: PurchaseOrg,
        ValueListProperty: 'PurchaseOrg',
      }, ],
      Label         : 'Purchase Organization'
    },
    Common.ValueListWithFixedValues: false
  )
};

annotate service.EsnData with @(UI.LineItem #tableMacro: [
  {
    $Type: 'UI.DataField',
    Value: Esn,
    Label: '{i18n>Esn}',
  },
  {
    $Type: 'UI.DataField',
    Value: Label,
    Label: '{i18n>Label}',
  },
  {
    $Type: 'UI.DataField',
    Value: Synonyms,
    Label: '{i18n>Synonym}',
  },
  {
    $Type : 'UI.DataFieldForAction',
    Action: 'AdminService.EntityContainer/addESN',
    Label : 'Add/Update ESN Data'
  }
]);

annotate service.CompanyCodes with @(UI.LineItem #tableMacro: [
  {
    $Type: 'UI.DataField',
    Value: CompanyCode,
    Label: '{i18n>Name}',
  },
  {
    $Type : 'UI.DataFieldForAction',
    Action: 'AdminService.EntityContainer/addCompany',
    Label : 'Add Company Code'
  }
]);

annotate service.PurchaseOrganizations with @(UI.LineItem #Division: [
  {
    $Type: 'UI.DataField',
    Value: PurchaseOrg,
    Label: '{i18n>Name}'
  },
  {
    $Type: 'UI.DataField',
    Value: Threshold,
    Label: '{i18n>Threshold}'
  },
  {
    $Type: 'UI.DataField',
    Value: PurchaseOrg,
    Label: '{i18n>Name}'
  },
  {
    $Type: 'UI.DataField',
    Value: Threshold,
    Label: '{i18n>Threshold}'
  },
  {
    $Type : 'UI.DataFieldForAction',
    Action: 'AdminService.EntityContainer/addDivision',
    Label : 'Add/Update Division'
  }
]);

annotate service.Plants with @(UI.LineItem #tableMacro: [
  {
    $Type: 'UI.DataField',
    Value: PlantCode,
    Label: '{i18n>Name}',
  },
  {
    $Type: 'UI.DataField',
    Value: IsEnableOnBehalf,
    Label: '{i18n>OnBehalfOfSupplier}',
  },
  {
    $Type : 'UI.DataFieldForAction',
    Action: 'AdminService.EntityContainer/addPlants',
    Label : 'Add/Update Plant'
  }
]);

annotate service.GLAccounts with @(UI.LineItem #tableMacro: [
  {
    $Type: 'UI.DataField',
    Value: GLAccount,
    Label: '{i18n>Code}',
  },
  {
    $Type: 'UI.DataField',
    Value: Description,
    Label: '{i18n>Description}',
  },
  {
    $Type : 'UI.DataFieldForAction',
    Action: 'AdminService.EntityContainer/addGLAccounts',
    Label : 'Add/Update GL Accounts'
  }
]);

annotate service.CostCenters with @(UI.LineItem #tableMacro: [
  {
    $Type: 'UI.DataField',
    Value: CostCenter,
    Label: '{i18n>Code}',
  },
  {
    $Type: 'UI.DataField',
    Value: Description,
    Label: '{i18n>Name}',
  },
  {
    $Type : 'UI.DataFieldForAction',
    Action: 'AdminService.EntityContainer/addCostCenter',
    Label : 'Add/Update Cost Center'
  }
]);

annotate service.UserGLAccountMapping with {
  GLAccount @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'GLAccounts',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: GLAccount,
        ValueListProperty: 'GLAccount',
      }],
      Label         : 'GL Account',
    },
    Common.ValueListWithFixedValues: true,
  )
};

annotate service.UserCostCentreMapping with {
  CostCenter @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'CostCenters',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: CostCenter,
        ValueListProperty: 'CostCenter',
      }],
      Label         : 'Cost Center',
    },
    Common.ValueListWithFixedValues: true
  )
};

annotate service.UserRolesAssignments with {
  BusinessRole @(
    Consumption.filter             : {selectionType: #SINGLE},
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'BusinessRoles',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: BusinessRole,
        ValueListProperty: 'BusinessRole',
      }],
      Label         : 'Roles',
    },
    Common.ValueListWithFixedValues: true,
  )
};

annotate service.PartnerCodes with @(UI.LineItem #tableMacro: [
  {
    $Type: 'UI.DataField',
    Value: PartnerCode,
    Label: '{i18n>Code}',
  },
  {
    $Type: 'UI.DataField',
    Value: Description,
    Label: '{i18n>Description}',
  },
  {
    $Type : 'UI.DataFieldForAction',
    Action: 'AdminService.EntityContainer/addPartnerCodes',
    Label : 'Add/Update Partner Code'
  }
]);

annotate service.PackingCodes with @(UI.LineItem #tableMacro: [
  {
    $Type: 'UI.DataField',
    Value: PackingCode,
    Label: '{i18n>Code}'
  },
  {
    $Type: 'UI.DataField',
    Value: Description,
    Label: '{i18n>Description}'
  },
  {
    $Type : 'UI.DataFieldForAction',
    Action: 'AdminService.EntityContainer/addPackingCodes',
    Label : 'Add/Update Packing Codes'
  }
]);

annotate service.PaymentTerms with @(UI.LineItem #tableMacro: [
  {
    $Type: 'UI.DataField',
    Value: PaymentTermskey,
    Label: '{i18n>PaymentTermskey}',
  },
  {
    $Type: 'UI.DataField',
    Value: DayLimit,
    Label: '{i18n>DayLimit}',
  },
  {
    $Type: 'UI.DataField',
    Value: Description,
    Label: '{i18n>Description}',
  },
  {
    $Type : 'UI.DataFieldForAction',
    Action: 'AdminService.EntityContainer/addPaymentTerms',
    Label : '{i18n>AddupdatePaymentTerms}'
  },
  {
    $Type: 'UI.DataField',
    Value: PaymentTermExplanation,
    Label: '{i18n>PaymentTermExplanation}',
  },
  {
    $Type: 'UI.DataField',
    Value: CashDiscount1Days,
    Label: '{i18n>CashDiscountDay1}',
  },
  {
    $Type: 'UI.DataField',
    Value: CashDiscount1Percent,
    Label: '{i18n>DiscPercent1}',
  },
  {
    $Type: 'UI.DataField',
    Value: CashDiscount2Days,
    Label: '{i18n>CashDiscountDay2}',
  },
  {
    $Type: 'UI.DataField',
    Value: CashDiscount2Percent,
    Label: '{i18n>DiscPercent2}',
  },
  {
    $Type: 'UI.DataField',
    Value: NetPaymentDays,
    Label: '{i18n>DaysNet}',
  },
]);

annotate service.ConfControl with @(UI.LineItem #tableMacro: [
  {
    $Type: 'UI.DataField',
    Value: ConfControlKey,
    Label: '{i18n>ConfControlKey}',
  },
  {
    $Type: 'UI.DataField',
    Value: Description,
    Label: '{i18n>Description}',
  },
  {
    $Type : 'UI.DataFieldForAction',
    Action: 'AdminService.EntityContainer/addConfControl',
    Label : 'Add/Update Conf Control'
  }
]);

annotate service.YAPartners with @(UI.LineItem #tableMacro: [
  {
    $Type: 'UI.DataField',
    Value: YACode,
    Label: '{i18n>YACode}',
  },

  {
    $Type : 'UI.DataFieldForAction',
    Action: 'AdminService.EntityContainer/addYAPartners',
    Label : 'Add/Update YA Partners'
  }
]);


annotate service.ShippingCodes with @(UI.LineItem #tableMacro: [
  {
    $Type: 'UI.DataField',
    Value: ShippingCode,
    Label: '{i18n>ShippingCode}',
  },
  {
    $Type: 'UI.DataField',
    Value: Description,
    Label: '{i18n>Description}',
  },

  {
    $Type : 'UI.DataFieldForAction',
    Action: 'AdminService.EntityContainer/addShippingCodes',
    Label : 'Add/Update Shipping Codes'
  }
]);

annotate service.POThreshold with @(UI.LineItem #tableMacro: [
  {
    $Type: 'UI.DataField',
    Value: Strat,
    Label: '{i18n>VendorCode}',
  },
  {
    $Type: 'UI.DataField',
    Value: Code1,
    Label: '{i18n>Code1}',
  },

  {
    $Type: 'UI.DataField',
    Value: Code2,
    Label: '{i18n>Code2}',
  },
  {
    $Type: 'UI.DataField',
    Value: Code3,
    Label: '{i18n>Code3}',
  },
  {
    $Type: 'UI.DataField',
    Value: Code4,
    Label: '{i18n>Code4}',
  },
  {
    $Type: 'UI.DataField',
    Value: Code5,
    Label: '{i18n>Code5}',
  },
  {
    $Type: 'UI.DataField',
    Value: Code6,
    Label: '{i18n>Code6}',
  },
  {
    $Type: 'UI.DataField',
    Value: Code7,
    Label: '{i18n>Code7}',
  },
  {
    $Type: 'UI.DataField',
    Value: Code8,
    Label: '{i18n>Code8}',
  },
  {
    $Type: 'UI.DataField',
    Value: Group,
    Label: '{i18n>Group}',
  },
  {
    $Type: 'UI.DataField',
    Value: ReleaseStrategy,
    Label: '{i18n>ReleaseStrategy}',
  },
  {
    $Type: 'UI.DataField',
    Value: ThresholdValue,
    Label: '{i18n>ThresholdValue}',
  },
  {
    $Type : 'UI.DataFieldForAction',
    Action: 'AdminService.EntityContainer/addPOThreshold',
    Label : 'Add/Update PO Threshold'
  }
]);


annotate service.EHS with @(UI.LineItem #tableMacro: [
  {
    $Type: 'UI.DataField',
    Value: VendorCode,
    Label: '{i18n>VendorCode}',
  },
  {
    $Type: 'UI.DataField',
    Value: VendorName,
    Label: '{i18n>VendorName}',
  },

  {
    $Type: 'UI.DataField',
    Value: SumNetOrderValue,
    Label: '{i18n>SumNetOrderValue}',
  },
  {
    $Type: 'UI.DataField',
    Value: ServiceLevel,
    Label: '{i18n>ServiceLevel}',
  },
  {
    $Type: 'UI.DataField',
    Value: VendorCategory,
    Label: '{i18n>VendorCategory}',
  },
  {
    $Type: 'UI.DataField',
    Value: CategoryAC,
    Label: '{i18n>CategoryAC}',
  },
  {
    $Type: 'UI.DataField',
    Value: Remarks,
    Label: '{i18n>Remarks}',
  },
  {
    $Type: 'UI.DataField',
    Value: EHSScore,
    Label: '{i18n>EHSScore}',
  },
  {
    $Type: 'UI.DataField',
    Value: LastEvalDate,
    Label: '{i18n>LastEvalDate}',
  },
  {
    $Type: 'UI.DataField',
    Value: EvalDueDate,
    Label: '{i18n>EvalDueDate}',
  },
  {
    $Type: 'UI.DataField',
    Value: Location,
    Label: '{i18n>Location}',
  },
  {
    $Type: 'UI.DataField',
    Value: EHSReviewComments,
    Label: '{i18n>EHSReviewComments}',
  },
  {
    $Type: 'UI.DataField',
    Value: TeamComments,
    Label: '{i18n>TeamComments}',
  },
  {
    $Type: 'UI.DataField',
    Value: OpenPO,
    Label: '{i18n>OpenPO}',
  },
  {
    $Type: 'UI.DataField',
    Value: SCMFEComments,
    Label: '{i18n>SCMFEComments}',
  },


  {
    $Type : 'UI.DataFieldForAction',
    Action: 'AdminService.EntityContainer/addEHS',
    Label : 'Add/Update EHS'
  }


]);

annotate service.TaxCodes with @(UI.LineItem #tableMacro: [
  {
    $Type: 'UI.DataField',
    Value: TaxCode,
    Label: '{i18n>TaxCode}',
  },
  {
    $Type: 'UI.DataField',
    Value: EUCode,
    Label: '{i18n>EUCode}',
  },
  {
    $Type: 'UI.DataField',
    Value: Type,
    Label: '{i18n>Type}',
  },
  {
    $Type: 'UI.DataField',
    Value: Description,
    Label: '{i18n>Description}',
  },
  {
    $Type : 'UI.DataFieldForAction',
    Action: 'AdminService.EntityContainer/addTaxCodes',
    Label : 'Add/Update Tax Codes'
  }
]);

annotate service.GBK with @(UI.LineItem #tableMacro: [
  {
    $Type: 'UI.DataField',
    Value: GBKCode,
    Label: '{i18n>GBKCode}',
  },
  {
    $Type : 'UI.DataFieldForAction',
    Action: 'AdminService.EntityContainer/addGBK',
    Label : 'Add/Update GBK'
  }
]);

annotate service.DocumentTypes with @(UI.LineItem #tableMacro: [
  {
    $Type: 'UI.DataField',
    Value: DocumentType,
    Label: '{i18n>DocumentType}',
  },
  {
    $Type: 'UI.DataField',
    Value: Description,
    Label: '{i18n>Description}',
  },
  {
    $Type : 'UI.DataFieldForAction',
    Action: 'AdminService.EntityContainer/addDocumentTypes',
    Label : 'Add/Update Document Types'
  }
]);

annotate service.ConditionTypes with @(UI.LineItem #tableMacro: [
  {
    $Type: 'UI.DataField',
    Value: ConditionType,
    Label: '{i18n>ConditionType}',
  },
  {
    $Type: 'UI.DataField',
    Value: Description,
    Label: '{i18n>Description}',
  },
  {
    $Type : 'UI.DataFieldForAction',
    Action: 'AdminService.EntityContainer/addConditionTypes',
    Label : 'Add/Update Condition Types'
  }
]);

annotate service.ServiceMaterials with @(UI.LineItem #tableMacro: [
  {
    $Type: 'UI.DataField',
    Value: MaterialGroup,
    Label: '{i18n>MaterialGroup}',
  },
  {
    $Type: 'UI.DataField',
    Value: ServiceNo,
    Label: '{i18n>ServiceNo}',
  },
  {
    $Type: 'UI.DataField',
    Value: Category,
    Label: '{i18n>Category}',
  },
  {
    $Type: 'UI.DataField',
    Value: CategoryDescription,
    Label: '{i18n>CategoryDescription}',
  },
  {
    $Type: 'UI.DataField',
    Value: Description,
    Label: '{i18n>Description}',
  },
  {
    $Type: 'UI.DataField',
    Value: Commodity,
    Label: '{i18n>Commodity}',
  },
  {
    $Type : 'UI.DataFieldForAction',
    Action: 'AdminService.EntityContainer/addServiceMaterials',
    Label : 'Add/Update Service Materials'
  }
]);


annotate service.ESNService with @(UI.LineItem #tableMacro: [
  {
    $Type: 'UI.DataField',
    Value: ESN,
    Label: '{i18n>Esn}',
  },
  {
    $Type: 'UI.DataField',
    Value: SAPShort,
    Label: '{i18n>SAPShort}',
  },
  {
    $Type: 'UI.DataField',
    Value: Label,
    Label: '{i18n>Label}',
  },
  {
    $Type: 'UI.DataField',
    Value: Synonyms,
    Label: '{i18n>Synonyms}',
  },
  {
    $Type : 'UI.DataFieldForAction',
    Action: 'AdminService.EntityContainer/addESNService',
    Label : 'Add/Update ESN Service'
  }
]);

annotate service.QESMatrix with @(UI.LineItem #tableMacro: [
  {
    $Type: 'UI.DataField',
    Value: QESCompanyCode,
    Label: '{i18n>QESCompanyCode}',
  },
  {
    $Type: 'UI.DataField',
    Value: QESCriteria,
    Label: '{i18n>QESCriteria}',
  },
  {
    $Type: 'UI.DataField',
    Value: ReleaseStrategy,
    Label: '{i18n>ReleaseStrategy}',
  },
  {
    $Type: 'UI.DataField',
    Value: AproverName,
    Label: '{i18n>AproverName}',
  },

  {
    $Type: 'UI.DataField',
    Value: ReleaseGroup,
    Label: '{i18n>ReleaseGroup}',
  },
  {
    $Type: 'UI.DataField',
    Value: ReleaseCode,
    Label: '{i18n>ReleaseCode}',
  },
  {
    $Type: 'UI.DataField',
    Value: AproverCategory,
    Label: '{i18n>AproverCategory}',
  },
  {
    $Type: 'UI.DataField',
    Value: GID,
    Label: '{i18n>Gid}',
  },

  {
    $Type: 'UI.DataField',
    Value: QESPurchsaseOrg,
    Label: '{i18n>QESPurchsaseOrg}',
  },

  {
    $Type: 'UI.DataField',
    Value: QuotesNO,
    Label: '{i18n>QuotesNO}',
  },

  {
    $Type: 'UI.DataField',
    Value: Advance,
    Label: '{i18n>Advance}',
  },
  {
    $Type: 'UI.DataField',
    Value: SSJ,
    Label: '{i18n>SSJ}',
  },

  {
    $Type: 'UI.DataField',
    Value: Criteria2,
    Label: '{i18n>Criteria2}',
  },
  {
    $Type: 'UI.DataField',
    Value: DelegationName,
    Label: '{i18n>DelegationName}',
  },
  {
    $Type: 'UI.DataField',
    Value: DelegationEmail,
    Label: '{i18n>DelegationEmail}',
  },


  {
    $Type : 'UI.DataFieldForAction',
    Action: 'AdminService.EntityContainer/addQESMatrix',
    Label : 'Add/Update QES Matrix'
  }
]);

annotate service.Clauses with @(UI.LineItem #tableMacro: [
  {
    $Type: 'UI.DataField',
    Value: Clause,
    Label: '{i18n>Clause}',
  },
  {
    $Type: 'UI.DataField',
    Value: CompanyCode,
    Label: '{i18n>CompanyCode}',
  },
  {
    $Type: 'UI.DataField',
    Value: Description,
    Label: '{i18n>Description}',
  },
  {
    $Type : 'UI.DataFieldForAction',
    Action: 'AdminService.EntityContainer/addClauses',
    Label : 'Add/Update Clauses'
  }
]);


annotate service.POConfirmationVendor with @(UI.LineItem #tableMacro: [
  {
    $Type: 'UI.DataField',
    Value: VendorNo,
    Label: '{i18n>VendorNo}',
  },
  {
    $Type: 'UI.DataField',
    Value: VendorEmail,
    Label: '{i18n>VendorEmail}',
  },
  {
    $Type: 'UI.DataField',
    Value: CompanyCode,
    Label: '{i18n>CompanyCode}',
  },
  {
    $Type: 'UI.DataField',
    Value: PurchaseOrg,
    Label: '{i18n>PurchaseOrg}',
  },
  {
    $Type: 'UI.DataField',
    Value: PlantCode,
    Label: '{i18n>PlantCode}',
  },
  {
    $Type: 'UI.DataField',
    Value: ConfirmationNotification,
    Label: '{i18n>ConfirmationNotification}',
  },
  {
    $Type: 'UI.DataField',
    Value: ConfirmationOverDueNotification,
    Label: '{i18n>ConfirmationOverDueNotification}',
  },
  {
    $Type: 'UI.DataField',
    Value: ConfirmationNotificationFrequency,
    Label: '{i18n>ConfirmationNotificationFrequency}',
  },
  {
    $Type: 'UI.DataField',
    Value: DeliveryNotification,
    Label: '{i18n>DeliveryNotification}',
  },
  {
    $Type: 'UI.DataField',
    Value: DeliveryOverDueNotification,
    Label: '{i18n>DeliveryOverDueNotification}',
  },
  {
    $Type: 'UI.DataField',
    Value: DeliveryNotificationFrequency,
    Label: '{i18n>DeliveryNotificationFrequency}',
  },
  {
    $Type: 'UI.DataField',
    Value: DeliveryReminderFirst,
    Label: '{i18n>DeliveryReminderFirst}',
  },
  {
    $Type: 'UI.DataField',
    Value: DeliveryReminderSecond,
    Label: '{i18n>DeliveryReminderSecond}',
  },
  {
    $Type: 'UI.DataField',
    Value: ConfirmationReminder,
    Label: '{i18n>ConfirmationReminder}',
  },
  {
    $Type: 'UI.DataField',
    Value: ConfirmationOverDueReminder,
    Label: '{i18n>ConfirmationOverDueReminder}',
  },
  {
    $Type : 'UI.DataFieldForAction',
    Action: 'AdminService.EntityContainer/addPOConfirmationVendor',
    Label : 'Add/Update PO Confirmation Vendor'
  }
]);
