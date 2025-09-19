using from '../../srv/rfq/rfq-service';

annotate RfqService.SupplierQuotation with @(
  UI.SelectionFields                         : [
    toSupplierQuotation.RequestForQuotationName,
    toSupplierQuotation.ID,
    toSupplier.Supplier,
    toSupplierQuotation.CompanyCode_CompanyCode,
    QuotationType,
    QtnLifecycleStatus,
    toSupplierQuotation.PurchasingOrganization,
    toSupplierQuotation.PurchasingGroup,
    createdBy,
    QuotationSubmissionDate,

  ],

  UI.Facets                                  : [
    {
      $Type : 'UI.CollectionFacet',
      Label : '{i18n>GeneralDetails1}',
      ID    : 'GeneralDetails',
      Facets: [
        {
          $Type : 'UI.ReferenceFacet',
          Label : '{i18n>BasicData}',
          ID    : 'BasicData',
          Target: '@UI.FieldGroup#BasicData',
        },
        {
          $Type : 'UI.ReferenceFacet',
          Label : '{i18n>RequestForQuotation1}',
          ID    : 'RequestForQuotation',
          Target: '@UI.FieldGroup#RequestForQuotation',
        },
        {
          $Type : 'UI.ReferenceFacet',
          Label : '{i18n>FollowOnDocument}',
          ID    : 'FollowonDocument',
          Target: '@UI.FieldGroup#FollowonDocument',
        },
      ],
    },
    {
      $Type : 'UI.ReferenceFacet',
      Label : '{i18n>DeliveryAndPaymentTerms1}',
      ID    : 'i18nDeliveryAndPaymentTerms1',
      Target: '@UI.FieldGroup#i18nDeliveryAndPaymentTerms1',
    },
    {
      $Type : 'UI.ReferenceFacet',
      Label : '{i18n>Items}',
      ID    : 'Items',
      Target: 'toQuotationItem/@UI.LineItem#Items1',
    },
    {
      $Type : 'UI.ReferenceFacet',
      Label : '{i18n>Notes}',
      ID    : 'Notes1',
      Target: 'toQuotationNotes/@UI.LineItem#Notes',
    },

  ],
  UI.FieldGroup #GeneralDetails              : {
    $Type: 'UI.FieldGroupType',
    Data : [],
  },
  UI.FieldGroup #BasicData                   : {
    $Type: 'UI.FieldGroupType',
    Data : [
      {
        $Type: 'UI.DataField',
        Value: toSupplier.Supplier,
        Label: '{i18n>Supplierbidder}',
      },
      {
        $Type: 'UI.DataField',
        Value: toSupplier.Address,
        Label: '{i18n>Address}',
      },
      {
        $Type: 'UI.DataField',
        Value: toSupplier.Country,
        Label: '{i18n>Country1}',
      },
      {
        $Type: 'UI.DataField',
        Value: QuotationSubmissionDate,
        Label: '{i18n>QuotationSubmissionDate}',
      }
    ],
  },
  UI.FieldGroup #RequestForQuotation         : {
    $Type: 'UI.FieldGroupType',
    Data : [
      {
        $Type: 'UI.DataField',
        Value: toSupplierQuotation.ID
      },
      {
        $Type: 'UI.DataField',
        Value: toSupplierQuotation.RequestForQuotation_Text,
        Label: '{i18n>RfqDescription}',
      },
      {
        $Type: 'UI.DataField',
        Value: toSupplierQuotation.QuotationDeadline,
        Label: '{i18n>QuotationDeadline}',
      },
    ],
  },
  UI.FieldGroup #FollowonDocument            : {
    $Type: 'UI.FieldGroupType',
    Data : [{
      $Type: 'UI.DataField',
      Value: FollowOnDocumentType,
      Label: '{i18n>Followondocumenttype}',
    }, ],
  },
  UI.FieldGroup #Items                       : {
    $Type: 'UI.FieldGroupType',
    Data : [],
  },
  UI.FieldGroup #i18nDeliveryAndPaymentTerms1: {
    $Type: 'UI.FieldGroupType',
    Data : [
      {
        $Type: 'UI.DataField',
        Value: PaymentTerms_PaymentTermskey,
        Label: '{i18n>PaymentTermskey}',
      },
      {
        $Type: 'UI.DataField',
        Value: PaymentTerms.CashDiscount1Days,
        Label: '{i18n>CashDiscountDays1}',
      },
      {
        $Type: 'UI.DataField',
        Value: PaymentTerms.CashDiscount1Percent,
        Label: '{i18n>DiscPercent1}',
      },
      {
        $Type: 'UI.DataField',
        Value: PaymentTerms.CashDiscount2Days,
        Label: '{i18n>CashDiscountDays2}',
      },
      {
        $Type: 'UI.DataField',
        Value: PaymentTerms.CashDiscount2Percent,
        Label: '{i18n>DiscPercent2}',
      },
      {
        $Type: 'UI.DataField',
        Value: PaymentTerms.NetPaymentDays,
        Label: '{i18n>DaysNet}',
      },
      {
        $Type: 'UI.DataField',
        Value: toSupplierQuotation.TargetAmount,
        Label: '{i18n>Target}',
      },
      {
        $Type: 'UI.DataField',
        Value: DocumentCurrency_code,
      },
      {
        $Type: 'UI.DataField',
        Value: toSupplierQuotation.IncotermsVersion,
        Label: '{i18n>IncotermsVersion}',
      },
      {
        $Type: 'UI.DataField',
        Value: toSupplierQuotation.IncotermsClassification,
        Label: '{i18n>Incoterms}',
      },
      {
        $Type: 'UI.DataField',
        Value: toSupplierQuotation.IncotermsLocation1,
        Label: '{i18n>IncotermsLocation1}',
      },
      {
        $Type: 'UI.DataField',
        Value: toSupplierQuotation.IncotermsLocation2,
        Label: '{i18n>IncotermsLocation2}',
      },

    ],
  },
  UI.LineItem                                : [
    {
      $Type: 'UI.DataField',
      Value: SupplierQuotation,
    },

    {
      $Type: 'UI.DataField',
      Value: toSupplier.Supplier
    },
    {
      $Type: 'UI.DataField',
      Value: TotalNetAmount,
      Label: '{i18n>TotalQuotationNetValue}',
    },
    {
      $Type: 'UI.DataField',
      Value: toSupplierQuotation.QuotationDeadline,
      Label: '{i18n>QuotationDeadlineDate}',
    },
    {
      $Type: 'UI.DataField',
      Value: QtnLifecycleStatus,
    },
    {
      $Type: 'UI.DataField',
      Value: DocumentCurrency_code,
    },
    {
      $Type: 'UI.DataField',
      Value: toSupplierQuotation.PurContrValidityStartDate,
      Label: '{i18n>ValidityDate}',
    },
    {
      $Type: 'UI.DataField',
      Value: toSupplierQuotation.TargetAmount,
      Label: '{i18n>TargetValue}',
    },
    {
      $Type: 'UI.DataField',
      Value: QuotationType,
    },
    {
      $Type: 'UI.DataField',
      Value: SupplierQuotation_Text,
      Label: '{i18n>Description}',
    },
    {
      $Type: 'UI.DataField',
      Value: modifiedAt,
    },
    {
      $Type: 'UI.DataField',
      Value: toSupplierQuotation.PurchasingGroup,
    },
    {
      $Type: 'UI.DataField',
      Value: toSupplierQuotation.PurchasingOrganization,
    },
    {
      $Type: 'UI.DataField',
      Value: toSupplierQuotation.CompanyCode.CompanyCode,
      Label: '{i18n>CompanyCode}',
    },
    {
      $Type: 'UI.DataField',
      Value: toSupplierQuotation.Language_key_code,
    },
    {
      $Type: 'UI.DataField',
      Value: toSupplierQuotation.PaymentTerms.PaymentTermskey,
      Label: '{i18n>PaymentTermskey}',
    },
    {
      $Type: 'UI.DataField',
      Value: toSupplierQuotation.PurchasingDocumentCategory,
      Label: '{i18n>PurchDocCategory}',
    },
    {
      $Type: 'UI.DataField',
      Value: toSupplierQuotation.FollowOnDocumentType,
      Label: 'FollowOnDocumentType',
    },
    {
      $Type: 'UI.DataField',
      Value: toSupplierQuotation.IncotermsVersion_Text,
      Label: '{i18n>Incoterms}',
    },
    {
      $Type: 'UI.DataField',
      Value: toSupplierQuotation.IncotermsVersion,
      Label: '{i18n>IncotermsVersion}',
    },
    {
      $Type: 'UI.DataField',
      Value: toSupplierQuotation.IncotermsTransferLocation,
      Label: '{i18n>Incotermspart2}',
    },
    {
      $Type: 'UI.DataField',
      Value: toSupplierQuotation.IncotermsLocation2,
      Label: '{i18n>IncotermsLocation2}',
    },
    {
      $Type: 'UI.DataField',
      Value: toSupplierQuotation.IncotermsLocation1,
      Label: '{i18n>IncotermsLocation1}',
    },
  ],
  UI.HeaderInfo                              : {
    TypeName      : '{i18n>SupplierQuotation}',
    TypeNamePlural: '',
    Title         : {
      $Type: 'UI.DataField',
      Value: ID,
    },
  },
);


annotate RfqService.QuotationItem with @(

  UI.LineItem #Items1              : [
    {
      $Type: 'UI.DataField',
      Value: toSupplierQuotation.SupplierQuotation,
      Label: '{i18n>SupplierQuotationItem}',
    },
    {
      $Type: 'UI.DataField',
      Value: toSupplierQuotation.SupplierQuotation_Text,
      Label: '{i18n>ShortText}',
    },
    {
      $Type: 'UI.DataField',
      Value: toRFQItem.Material,
      Label: '{i18n>Material}',
    },
    {
      $Type: 'UI.DataField',
      Value: toRFQItem.RequestForQuotationItem,
      Label: '{i18n>RfqItem}',
    },
    {
      $Type: 'UI.DataField',
      Value: toRFQItem.OrderQuantityUnit,
      Label: '{i18n>RequestedQuantity}',
    },
    {
      $Type: 'UI.DataField',
      Value: QuotationQuantity,
      Label: '{i18n>QuotationQuantity}',
    },
    {
      $Type: 'UI.DataField',
      Value: AwardedQuantity,
      Label: '{i18n>AwardedQuantity}',
    },
    {
      $Type: 'UI.DataField',
      Value: toSupplierQuotation.toQuotationItem.NetPriceInPurchasingInfoRecord,
      Label: '{i18n>NetOrderPrice}',
    },
    {
      $Type: 'UI.DataField',
      Value: toSupplierQuotation.TotalNetAmount,
      Label: '{i18n>QuotationNetValue}',
    },
    {
      $Type: 'UI.DataField',
      Value: toRFQItem.PurchasingInfoRecordUpdateCode,
      Label: '{i18n>PurchasingInfoRecord}',
    },

  ],

  UI.Facets                        : [{
    $Type : 'UI.ReferenceFacet',
    Label : '{i18n>QuotationItems}',
    ID    : 'i18nQuotationItems',
    Target: '@UI.FieldGroup#i18nQuotationItems',
  }, ],
  UI.FieldGroup #i18nQuotationItems: {
    $Type: 'UI.FieldGroupType',
    Data : [
      {
        $Type: 'UI.DataField',
        Value: toSupplierQuotation.SupplierQuotation,
      },
      {
        $Type: 'UI.DataField',
        Value: toSupplierQuotation.SupplierQuotation_Text,
        Label: '{i18n>ShortText}',
      },
      {
        $Type: 'UI.DataField',
        Value: toRFQItem.Material,
        Label: '{i18n>Material}',
      },
      {
        $Type: 'UI.DataField',
        Value: toRFQItem.RequestForQuotationItem,
        Label: '{i18n>RfqItem}',
      },
      {
        $Type: 'UI.DataField',
        Value: toRFQItem.OrderQuantityUnit,
        Label: '{i18n>RequestedQuantity}',
      },
      {
        $Type: 'UI.DataField',
        Value: QuotationQuantity,
        Label: '{i18n>QuotationQuantity}',
      },
      {
        $Type: 'UI.DataField',
        Value: AwardedQuantity,
        Label: '{i18n>AwardedQuantity}',
      },
      {
        $Type: 'UI.DataField',
        Value: toSupplierQuotation.toQuotationItem.NetPriceInPurchasingInfoRecord,
        Label: '{i18n>NetOrderPrice}',
      },
      {
        $Type: 'UI.DataField',
        Value: toSupplierQuotation.TotalNetAmount,
        Label: '{i18n>QuotationNetValue}',
      },
      {
        $Type: 'UI.DataField',
        Value: toRFQItem.PurchasingInfoRecordUpdateCode,
        Label: '{i18n>PurchasingInfoRecord}',
      },
    ],
  },
  UI.HeaderInfo                    : {
    TypeName      : '{i18n>QuotationItems}',
    TypeNamePlural: '',
  },
);

annotate RfqService.QuotationNotes with {
  Languagekey @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'Languages',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: Languagekey,
        ValueListProperty: 'name',
      }, ],
    },
    Common.ValueListWithFixedValues: true
  )
};


annotate RfqService.RfqRequest with {
  RequestForQuotation       @Common.FieldControl: #ReadOnly;
  FollowOnDocumentType      @Common.FieldControl: #ReadOnly;
  RequestForQuotation_Text  @Common.FieldControl: #ReadOnly;

  RFQAwardingType           @(
    Common.Label       : 'toSupplierQuotation/RFQAwardingType',
    Common.FieldControl: #ReadOnly
  );

  RFQExternalProcessingType @(
    Common.Label       : 'toSupplierQuotation/RFQExternalProcessingType',
    Common.FieldControl: #ReadOnly
  );

  RFQPublishingDate         @Common.Label       : 'toSupplierQuotation/RFQPublishingDate';
};

annotate RfqService.SupplierQuotation with {
  Country            @Common.FieldControl: #ReadOnly;
  AddressID          @Common.FieldControl: #ReadOnly;
  RFQItem            @Common.Label       : 'RFQItem';


  QtnLifecycleStatus @(
    Common.Label                   : '{i18n>Status}',
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'QtnLifecycleStatus',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: QtnLifecycleStatus,
        ValueListProperty: 'QtnLifecycleStatus'
      }]
    },
    Common.ValueListWithFixedValues: true
  );

  QuotationType      @(
    Common.Label                   : '{i18n>QuotationType}',
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'QuotationType',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: QuotationType,
        ValueListProperty: 'QuotationType'
      }]
    },
    Common.ValueListWithFixedValues: true
  );
  SupplierQuotation  @(
    Common.Label       : '{i18n>SupplierQuotation}',
    Common.FieldControl: #ReadOnly,
  );
  Supplier           @(
    Common.Label                   : '{i18n>Supplier}',
    Common.FieldControl            : #ReadOnly,
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'Suppliers',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: Supplier,
        ValueListProperty: 'Supplier',
      }, ],
    },
    Common.ValueListWithFixedValues: true,
  )
};

annotate RfqService.QuotationItem with {

  AwardedQuantity @Common.FieldControl: #ReadOnly;
};

annotate RfqService.QuotationNotes with @(UI.LineItem #Notes: [
  {
    $Type : 'UI.DataFieldForAction',
    Action: 'RfqService.EntityContainer/addNote',
    Label : '{i18n>AddNote}',
  },
  {
    $Type: 'UI.DataField',
    Value: Languagekey,
    Label: '{i18n>Languagekey}',
  },
  {
    $Type: 'UI.DataField',
    Value: Text,
    Label: '{i18n>Text}',
  },
]);


annotate RfqService.SupplierQuotation with {
  PaymentTerms @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'PaymentTerms',
      Parameters    : [
        {
          $Type            : 'Common.ValueListParameterInOut',
          LocalDataProperty: PaymentTerms_PaymentTermskey,
          ValueListProperty: 'PaymentTermskey',
        },
        {
          $Type            : 'Common.ValueListParameterDisplayOnly',
          ValueListProperty: 'DayLimit',
        },
        {
          $Type            : 'Common.ValueListParameterDisplayOnly',
          ValueListProperty: 'Description',
        },
        {
          $Type            : 'Common.ValueListParameterDisplayOnly',
          ValueListProperty: 'PaymentTermExplanation',
        },
        {
          $Type            : 'Common.ValueListParameterOut',
          ValueListProperty: 'CashDiscount1Days',
          LocalDataProperty: PaymentTerms.CashDiscount1Days,
        },
        {
          $Type            : 'Common.ValueListParameterOut',
          ValueListProperty: 'CashDiscount1Percent',
          LocalDataProperty: PaymentTerms.CashDiscount1Percent,
        },
        {
          $Type            : 'Common.ValueListParameterOut',
          ValueListProperty: 'CashDiscount2Days',
          LocalDataProperty: PaymentTerms.CashDiscount2Days,
        },
        {
          $Type            : 'Common.ValueListParameterOut',
          ValueListProperty: 'CashDiscount2Percent',
          LocalDataProperty: PaymentTerms.CashDiscount2Percent,
        },
        {
          $Type            : 'Common.ValueListParameterOut',
          ValueListProperty: 'NetPaymentDays',
          LocalDataProperty: PaymentTerms.NetPaymentDays,
        },
      ],
    },
    Common.ValueListWithFixedValues: false
  )
};

annotate RfqService.SupplierQuotation with {
  QuotationDeadline @Common.FieldControl: #ReadOnly
};

annotate RfqService.SupplierQuotation with {
  FollowOnDocumentType @Common.FieldControl: #ReadOnly
};

annotate RfqService.Bidders with {
  Supplier @Common.FieldControl: #ReadOnly
};

annotate RfqService.Bidders with {
  Address @Common.FieldControl: #ReadOnly
};

annotate RfqService.Bidders with {
  Country @Common.FieldControl: #ReadOnly
};
