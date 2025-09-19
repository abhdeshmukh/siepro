using PurchaseRequestService as service from '../../srv/purchaserequest/purchaserequest-service';
using from '../../db/schema';
using from '../../db/purchaserequest.schema';


annotate service.PurchaseRequestDetails with @(UI.FieldGroup #GeneratedGroup: {
  $Type: 'UI.FieldGroupType',
  Data : [
    {
      $Type: 'UI.DataField',
      Label: 'PrNumber',
      Value: PrNumber,
    },
    {
      $Type: 'UI.DataField',
      Label: 'PrItem',
      Value: PrItem,
    },
    {
      $Type: 'UI.DataField',
      Label: 'PrDate',
      Value: PrDate,
    },
    {
      $Type: 'UI.DataField',
      Label: 'PurchasingOrganization',
      Value: PurchasingOrganization,
    },
    {
      $Type: 'UI.DataField',
      Label: 'PurchasingGroup',
      Value: PurchasingGroup,
    },
    {
      $Type: 'UI.DataField',
      Label: 'Recipient',
      Value: Recipient,
    },
    {
      $Type: 'UI.DataField',
      Label: 'RegisteredEmail1',
      Value: RegisteredEmail1,
    },
    {
      $Type: 'UI.DataField',
      Label: 'RegisteredEmail2',
      Value: RegisteredEmail2,
    },
    {
      $Type: 'UI.DataField',
      Label: 'BillTo',
      Value: BillTo,
    },
    {
      $Type: 'UI.DataField',
      Label: 'Status',
      Value: Status,
    },
    {
      $Type: 'UI.DataField',
      Label: 'SecondaryBuyerId',
      Value: SecondaryBuyerId,
    },
    {
      $Type: 'UI.DataField',
      Label: 'TotalCost',
      Value: TotalCost,
    },
    {
      $Type: 'UI.DataField',
      Label: 'TotalEffectiveCost',
      Value: TotalEffectiveCost,
    },
    {
      $Type: 'UI.DataField',
      Label: 'ForwardedBy',
      Value: ForwardedBy,
    },
    {
      $Type: 'UI.DataField',
      Label: 'ForwardedByEmail',
      Value: ForwardedByEmail,
    },
    {
      $Type: 'UI.DataField',
      Label: 'EccnNumber',
      Value: EccnNumber,
    },
    {
      $Type: 'UI.DataField',
      Label: 'Remarks',
      Value: Remarks,
    }
  ],
},

);

annotate service.PurchaseRequestDetails with @(
  UI.CreateHidden                            : {$edmJson: {$Path: '/Configuration/isManager'}},
  UI.DeleteHidden                            : {$edmJson: {$Path: '/Configuration/isManager'}},
  UI.Facets                                  : [
    {
      $Type : 'UI.ReferenceFacet',
      Label : '{i18n>PurchaseRequestDetails}',
      ID    : 'PurchaseRequestDetails',
      Target: '@UI.FieldGroup#PurchaseRequestDetails',
    },
    {
      $Type : 'UI.ReferenceFacet',
      Label : 'Reporting Managers',
      ID    : 'ReportingManagers',
      Target: '@UI.FieldGroup#ReportingManagers',
    },

    {
      $Type : 'UI.ReferenceFacet',
      Label : '{i18n>LineItems}',
      ID    : 'LineItems',
      Target: 'toLineItemDetails/@UI.LineItem#LineItems',
    },

  ],
  UI.LineItem                                : [
    {
      $Type: 'UI.DataField',
      Label: '{i18n>PrNumber}',
      Value: PrNumber,
    },
    {
      $Type: 'UI.DataField',
      Value: toLineItemDetails.MaterialCode,
      Label: '{i18n>Materialservicecode}',
    },
    {
      $Type: 'UI.DataField',
      Label: '{i18n>PrDate}',
      Value: PrDate,
    },
    {
      $Type: 'UI.DataField',
      Label: '{i18n>PurchasingOrganization}',
      Value: PurchasingOrganization,
    },
    {
      $Type: 'UI.DataField',
      Value: CompanyCode_CompanyCode,
      Label: '{i18n>CompanyCode}',
    },
    {
      $Type: 'UI.DataField',
      Value: Status,
      Label: '{i18n>Status}',
    },
    {
      $Type: 'UI.DataField',
      Value: Remarks,
      Label: '{i18n>Remarks}',
    },
    {
      $Type        : 'UI.DataFieldForAction',
      Action       : 'PurchaseRequestService.delegatePurchaseRequest',
      Label        : 'Change Deligation',
      ![@UI.Hidden]: {$edmJson: {$Path: '/Configuration/isManager'}}
    },

    {
      $Type              : 'UI.DataFieldForAction',
      Label              : 'Copy',
      Action             : 'PurchaseRequestService.ProductCopy',
      ![@UI.IsCopyAction]: true,
      ![@UI.Hidden]      : {$edmJson: {$Path: '/Configuration/isManager'}}
    },
    {
      $Type          : 'UI.DataFieldForIntentBasedNavigation',
      SemanticObject : 'SalesOrder',
      Action         : 'manageInline',
      Label          : 'IBNwithcontext',
      RequiresContext: true
    }
  ],
  UI.SelectionPresentationVariant #all       : {
    $Type              : 'UI.SelectionPresentationVariantType',
    Text               : 'All',
    SelectionVariant   : {
      $Type        : 'UI.SelectionVariantType',
      Text         : 'All',
      SelectOptions: [{
        $Type       : 'UI.SelectOptionType',
        PropertyName: Status,
        Ranges      : [{
          $Type : 'UI.SelectionRangeType',
          Sign  : #I,
          Option: #NE,
          Low   : null
        }]
      }]
    },
    PresentationVariant: {
      $Type         : 'UI.PresentationVariantType',
      Visualizations: ['@UI.LineItem']
    }
  },
  UI.SelectionPresentationVariant #inprogress: {
    $Type              : 'UI.SelectionPresentationVariantType',
    Text               : 'PR in Progress',
    SelectionVariant   : {
      $Type        : 'UI.SelectionVariantType',
      Text         : 'PR in Progress',
      SelectOptions: [{
        $Type       : 'UI.SelectOptionType',
        PropertyName: Status,
        Ranges      : [
          {
            $Type : 'UI.SelectionRangeType',
            Sign  : #I,
            Option: #EQ,
            Low   : 'APPROVED'
          },
          {
            $Type : 'UI.SelectionRangeType',
            Sign  : #I,
            Option: #EQ,
            Low   : 'SUBMITTED FOR REVIEW'
          },
        ]
      }]
    },
    PresentationVariant: {
      $Type         : 'UI.PresentationVariantType',
      Visualizations: ['@UI.LineItem']
    }
  },
  UI.SelectionPresentationVariant #indraft   : {
    $Type              : 'UI.SelectionPresentationVariantType',
    Text               : 'PR in Draft',
    SelectionVariant   : {
      $Type        : 'UI.SelectionVariantType',
      Text         : 'Rejected PRs',
      SelectOptions: [{
        $Type       : 'UI.SelectOptionType',
        PropertyName: Status,
        Ranges      : [{
          $Type : 'UI.SelectionRangeType',
          Sign  : #I,
          Option: #EQ,
          Low   : 'DRAFT'
        }]
      }]
    },
    PresentationVariant: {
      $Type         : 'UI.PresentationVariantType',
      Visualizations: ['@UI.LineItem']
    }
  },
  UI.SelectionPresentationVariant #todo      : {
    $Type              : 'UI.SelectionPresentationVariantType',
    Text               : 'To Do Tasks',
    SelectionVariant   : {
      $Type        : 'UI.SelectionVariantType',
      Text         : 'To Do Tasks',
      SelectOptions: [{
        $Type       : 'UI.SelectOptionType',
        PropertyName: Status,
        Ranges      : [{
          $Type : 'UI.SelectionRangeType',
          Sign  : #I,
          Option: #EQ,
          Low   : 'REJECTED'
        }]
      }]
    },
    PresentationVariant: {
      $Type         : 'UI.PresentationVariantType',
      Visualizations: ['@UI.LineItem']
    }
  },
  UI.SelectionFields                         : [PrNumber, ],
  UI.FieldGroup #PurchaseRequestDetails      : {
    $Type: 'UI.FieldGroupType',
    Data : [
      {
        $Type: 'UI.DataField',
        Value: PurchasingOrganization,
        Label: '{i18n>PurchasingOrganization}',

      },
      {
        $Type: 'UI.DataField',
        Value: toUserInfo_GID,
        Label: '{i18n>EmployeeCode1}',
      },
      {
        $Type: 'UI.DataField',
        Value: CompanyCode_code,
        Label: '{i18n>CompanyCode}',
      },
      {
        $Type: 'UI.DataField',
        Value: PurchasingGroup,
        Label: '{i18n>PurchasingGroup}',
      },
      {
        $Type: 'UI.DataField',
        Value: PlantCode,
        Label: '{i18n>Plant}',
      },
      {
        $Type: 'UI.DataField',
        Value: toPurchaseOrgs_PurchaseOrg,
        Label: '{i18n>Division}',
      },
      {
        $Type: 'UI.DataField',
        Value: Recipient,
        Label: '{i18n>Recipient}',
      },
      {
        $Type: 'UI.DataField',
        Value: RegisteredEmail1,
        Label: '{i18n>Registeredemail1}',
      },
      {
        $Type: 'UI.DataField',
        Value: RegisteredEmail2,
        Label: '{i18n>Registeredemail2}',
      },
      {
        $Type: 'UI.DataField',
        Value: ContactPerson,
        Label: '{i18n>ContactPerson}',
      },
      {
        $Type: 'UI.DataField',
        Value: toUserInfo.toAddress.DeliveryAddressTitle,
        Label: '{i18n>DeliveryAddressTitle}',
      },
      {
        $Type: 'UI.DataField',
        Value: toUserInfo.toAddress.DeliveryAddressName,
        Label: '{i18n>DeliveryAddressName}',
      },
      {
        $Type: 'UI.DataField',
        Value: toUserInfo.toAddress.DeliveryAddressName1,
        Label: '{i18n>DeliveryAddressName1}',
      },
      {
        $Type: 'UI.DataField',
        Value: toUserInfo.toAddress.StreetOrHouseNo,
        Label: '{i18n>StreetOrHouseNumber}',
      },
      {
        $Type: 'UI.DataField',
        Value: toUserInfo.toAddress.District,
        Label: '{i18n>District}',
      },
      {
        $Type: 'UI.DataField',
        Value: toUserInfo.toAddress.PostalCode,
        Label: '{i18n>PostalCode}',
      },
      {
        $Type: 'UI.DataField',
        Value: toUserInfo.toAddress.City,
        Label: '{i18n>City}',
      },
      {
        $Type: 'UI.DataField',
        Value: toUserInfo.toAddress.Country,
        Label: '{i18n>Country1}',
      },
      {
        $Type: 'UI.DataField',
        Value: toUserInfo.toAddress.Region,
        Label: '{i18n>Region}',
      },
      {
        $Type: 'UI.DataField',
        Value: Remarks,
        Label: '{i18n>Remarks}',
      },
      {
        $Type: 'UI.DataField',
        Value: EccnNumber,
        Label: '{i18n>EccnNumber}',
      },
    ],
  },
  UI.FieldGroup #ReportingManagers           : {
    $Type: 'UI.FieldGroupType',
    Data : [
      {
        $Type: 'UI.DataField',
        Value: toReportingManager.GID,
        Label: '{i18n>Gid}',
      },
      {
        $Type: 'UI.DataField',
        Value: toReportingManager.Email,
        Label: '{i18n>Email}',
      },
      {
        $Type: 'UI.DataField',
        Value: toReportingManager.Name,
        Label: '{i18n>Name}',
      },
    ],
  },
);

annotate service.LineItemDetails with @(
  UI.LineItem #LineItems        : [
    {
      $Type: 'UI.DataField',
      Value: ItemCategory,
      Label: '{i18n>Itemcategory}',
    },
    {
      $Type: 'UI.DataField',
      Value: MaterialCode,
      Label: '{i18n>Materialcode}',
    },
    {
      $Type: 'UI.DataField',
      Value: HsnSac,
      Label: '{i18n>Hsnsac}',
    },
    {
      $Type: 'UI.DataField',
      Value: ShortText,
      Label: '{i18n>Shorttext}',
    },
    {
      $Type: 'UI.DataField',
      Value: Quantity,
      Label: 'Quantity',
    },
    {
      $Type: 'UI.DataField',
      Value: OrderingUnit,
      Label: '{i18n>Orderingunit}',
    },
    {
      $Type: 'UI.DataField',
      Value: Budget,
      Label: '{i18n>Budget}',
    },
    {
      $Type: 'UI.DataField',
      Value: AccAssignmentCategory,
      Label: '{i18n>AccountAssignmentCategory}',
    },
    {
      $Type: 'UI.DataField',
      Value: VendorCode,
      Label: '{i18n>Vendorcode}',
    },
    {
      $Type: 'UI.DataField',
      Value: VendorName,
      Label: '{i18n>Vendorname}',
    },
  ],
  UI.HeaderFacets               : [

  ],
  UI.FieldGroup #gen            : {
    $Type: 'UI.FieldGroupType',
    Data : [

    ],
  },
  UI.FieldGroup #AccountDetails : {
    $Type: 'UI.FieldGroupType',
    Data : [
      {
        $Type: 'UI.DataField',
        Value: AccAssignmentCategory,
        Label: 'AccAssignmentCategory',
      },
      {
        $Type: 'UI.DataField',
        Value: SalesOrderNo,
        Label: 'SalesOrderNo',
      },
    ],
  },
  UI.FieldGroup #VendorDetails  : {
    $Type: 'UI.FieldGroupType',
    Data : [],
  },
  UI.Facets                     : [
    {
      $Type : 'UI.ReferenceFacet',
      Label : '{i18n>MaterialMaster}',
      ID    : 'materialnew',
      Target: '@UI.FieldGroup#materialnew',
    },
    {
      $Type : 'UI.ReferenceFacet',
      Label : '{i18n>AccountDetails}',
      ID    : 'Accdetails',
      Target: '@UI.FieldGroup#Accdetails',
    },
    {
      $Type : 'UI.ReferenceFacet',
      Label : '{i18n>VendorDetails}',
      ID    : 'VendorDetails',
      Target: '@UI.FieldGroup#VendorDetails1',
    },
  ],
  UI.FieldGroup #AccountDetails1: {
    $Type: 'UI.FieldGroupType',
    Data : [
      {
        $Type: 'UI.DataField',
        Value: AccAssignmentCategory,
        Label: 'AccAssignmentCategory',
      },
      {
        $Type: 'UI.DataField',
        Value: SalesOrderNo,
        Label: 'SalesOrderNo',
      },
    ],
  },
  UI.FieldGroup #VendorDetails1 : {
    $Type: 'UI.FieldGroupType',
    Data : [
      {
        $Type: 'UI.DataField',
        Value: VendorCode,
        Label: '{i18n>Vendorcode}',
      },
      {
        $Type: 'UI.DataField',
        Value: VendorName,
        Label: '{i18n>Vendorname}',
      },
      {
        $Type: 'UI.DataField',
        Value: VendorLocation,
        Label: '{i18n>Vendorlocation}',
      },
    ],
  },
  UI.FieldGroup #materialnew    : {
    $Type: 'UI.FieldGroupType',
    Data : [
      {
        $Type: 'UI.DataField',
        Value: ItemCategory,
        Label: '{i18n>ItemCategory}',
      },
      {
        $Type: 'UI.DataField',
        Value: WithMaterialNo,
        Label: 'With Material No',

      },
      {
        $Type: 'UI.DataField',
        Value: ServiceCategory_MaterialGroup,
        Label: '{i18n>ServiceCategory}',
      },
      {
        $Type: 'UI.DataField',
        Value: ESN_Esn,
        Label: '{i18n>Esn}',
      },
      {
        $Type: 'UI.DataField',
        Value: MaterialCode,
        Label: '{i18n>MaterialServiceCode}',
      },
      {
        $Type: 'UI.DataField',
        Value: HsnSac,
        Label: '{i18n>Hsnsac1}',
      },
      {
        $Type: 'UI.DataField',
        Value: ShortText,
        Label: '{i18n>ShortText}',
      },
      {
        $Type: 'UI.DataField',
        Value: Quantity,
        Label: '{i18n>Quantity}',
      },
      {
        $Type: 'UI.DataField',
        Value: OrderingUnit,
        Label: '{i18n>OrderingUnit}',
      },
      {
        $Type: 'UI.DataField',
        Value: Budget,
        Label: '{i18n>Budget}',
      },
      {
        $Type: 'UI.DataField',
        Value: Currency_code,
        Label: '{i18n>Currency}',
      },
      {
        $Type: 'UI.DataField',
        Value: DeliveryDate,
        Label: '{i18n>DeliveryDate}',
      },
      {
        $Type: 'UI.DataField',
        Value: Warranties,
        Label: '{i18n>Warranties}',
      },
      {
        $Type: 'UI.DataField',
        Value: ItemDesc,
        Label: '{i18n>ItemDescmaxChar1500}',
      },
      {
        $Type: 'UI.DataField',
        Value: PoText,
        Label: '{i18n>PoTextmaxChar1500}',
      },
    ],
  },
  UI.FieldGroup #Accdetails     : {
    $Type: 'UI.FieldGroupType',
    Data : [
      {
        $Type: 'UI.DataField',
        Value: AccAssignmentCategory,
        Label: '{i18n>AccountAssignmentCategory}',
      },
      {
        $Type: 'UI.DataField',
        Value: AccAssignmentValue_Dropdown_GID,
        Label: '{i18n>AccountAssignmentValue}',
      },
      {
        $Type: 'UI.DataField',
        Value: AccAssignmentValue_GID,
        Label: '{i18n>AccountAssignmentValue}',
      },
      {
        $Type: 'UI.DataField',
        Value: GlAccount_GID,
        Label: '{i18n>GlAccount}',
      },

      {
        $Type: 'UI.DataField',
        Value: SalesOrderNo,
        Label: '{i18n>Salesorderno}',
      },
      {
        $Type: 'UI.DataField',
        Value: CostCenter,
        Label: 'CostCenter',
      },
      {
        $Type: 'UI.DataField',
        Value: WbsElement,
        Label: 'WbsElement',
      },
    ],
  },
  UI.FieldGroup #dummy          : {
    $Type: 'UI.FieldGroupType',
    Data : [
      {
        $Type: 'UI.DataField',
        Value: AccAssignmentCategory,
        Label: 'AccAssignmentCategory',
      },
      {
        $Type: 'UI.DataField',
        Value: Budget,
        Label: 'Budget',
      },
    ],
  },
);


annotate service.LineItemDetails with {
  ItemCategory                @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'ItemCategories',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: ItemCategory,
        ValueListProperty: 'Code',
      }, ],
    },
    Common.ValueListWithFixedValues: true,
    Common.FieldControl            : #Mandatory,
  );
  WithMaterialNo              @(UI.Hidden: {$edmJson: {$Ne: [
    {$Path: 'ItemCategory'},
    'Standard'
  ]}});

  ServiceCategory             @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'ServiceMaterials',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: ServiceCategory_MaterialGroup,
        ValueListProperty: 'CategoryDescription',
      }, ],
    },
    Common.ValueListWithFixedValues: true,
    UI.Hidden                      : {$edmJson: {$Ne: [
      {$Path: 'ItemCategory'},
      'Service'
    ]}}
  );
  ESN                         @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'EsnData',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: ESN_Esn,
        ValueListProperty: 'Esn',
      }, ],
    },
    Common.ValueListWithFixedValues: true,
    Common.FieldControl            : #Mandatory,
  );
  ItemDesc                    @(
    UI.MultiLineText   : true,
    Common.FieldControl: #Mandatory,

  );
  PoText                      @(
    UI.MultiLineText   : true,
    Common.FieldControl: #Mandatory,
  );

  AccAssignmentCategory       @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'AccAssignmentCategoryList',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: AccAssignmentCategory,
        ValueListProperty: 'Code',
      }, ],
    },
    Common.ValueListWithFixedValues: true
  );

  WbsElement                  @(UI.Hidden: {$edmJson: {$Ne: [
    {$Path: 'AccAssignmentCategory'},
    'D-Indiv.cust./project'
  ]}});
  CostCenter                  @(UI.Hidden: {$edmJson: {$Ne: [
    {$Path: 'AccAssignmentCategory'},
    'F-Order'
  ]}});


  AccAssignmentValue_Dropdown @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'UserCostCentreMapping',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: AccAssignmentValue_CostCenter,
        ValueListProperty: 'GID'
      }]
    },
    UI.Hidden                      : {$edmJson: {$Ne: [
      {$Path: 'AccAssignmentCategory'},
      'K-Cost center'
    ]}},
    Common.ValueListWithFixedValues: true
  );

  AccAssignmentValue_Text     @(UI.Hidden: {$edmJson: {$Eq: [
    {$Path: 'AccAssignmentCategory'},
    'K-Cost center'
  ]}});
  HsnSac                      @Common.FieldControl: #Mandatory;
  ShortText                   @Common.FieldControl: #Mandatory;
  Quantity                    @Common.FieldControl: #Mandatory;
  Budget                      @Common.FieldControl: #Mandatory;
  DeliveryDate                @Common.FieldControl: #Mandatory

};

annotate service.LineItemDetails with {
  Currency @Common.ValueListWithFixedValues: true
};


annotate service.LineItemDetails with {
  GlAccount @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'UserGLAccountMapping',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: GlAccount_GID,
        ValueListProperty: 'GID',
      }, ],
    },
    Common.ValueListWithFixedValues: true
  )
};


annotate service.PurchaseRequestDetails with {
  PlantCode @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'UserPlantAssignments',
      Parameters    : [
        {
          $Type            : 'Common.ValueListParameterIn',
          LocalDataProperty: toUserInfo_GID,
          ValueListProperty: 'GID'
        },
        {
          $Type            : 'Common.ValueListParameterOut',
          LocalDataProperty: PlantCode,
          ValueListProperty: 'Plant'
        }

      ]
    },
    Common.ValueListWithFixedValues: true,
    Common.FieldControl            : #Mandatory,
  );
};

annotate service.PurchaseRequestDetails with {
  CompanyCode_code @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'UserCompanyCodeAssignments',
      Parameters    : [
        {
          $Type            : 'Common.ValueListParameterIn',
          LocalDataProperty: toUserInfo_GID,
          ValueListProperty: 'GID'
        },
        {
          $Type            : 'Common.ValueListParameterInOut',
          LocalDataProperty: CompanyCode_code,
          ValueListProperty: 'CompanyCode',
        },
      ],
    },
    Common.ValueListWithFixedValues: true,
    Common.FieldControl            : #Mandatory,
  )
};

annotate service.PurchaseRequestDetails with {
  toPurchaseOrgs @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'UserPurchaseOrgAssignments',
      Parameters    : [
        {
          $Type            : 'Common.ValueListParameterIn',
          LocalDataProperty: toUserInfo_GID,
          ValueListProperty: 'GID'
        },
        {
          $Type            : 'Common.ValueListParameterInOut',
          LocalDataProperty: toPurchaseOrgs_GID,
          ValueListProperty: 'PurchaseOrg',
        },
      ],
      Label         : 'Division',
    },
    Common.ValueListWithFixedValues: true,
    Common.FieldControl            : #Mandatory,
  )
};

annotate service.PurchaseRequestDetails with {
  PurchasingOrganization @Common.FieldControl: #Mandatory;
  toUserInfo             @Common.FieldControl: #Mandatory;
  PurchasingGroup        @Common.FieldControl: #Mandatory;
  Recipient              @Common.FieldControl: #Mandatory;
  RegisteredEmail1       @Common.FieldControl: #Mandatory;
  RegisteredEmail2       @Common.FieldControl: #Mandatory;
  ContactPerson          @Common.FieldControl: #Mandatory;
  EccnNumber             @Common.FieldControl: #ReadOnly;
};

annotate service.ReportingManager with {
  GID @Common.FieldControl: #ReadOnly
};

annotate service.ReportingManager with {
  Email @Common.FieldControl: #ReadOnly
};

annotate service.ReportingManager with {
  Name @Common.FieldControl: #ReadOnly
};
