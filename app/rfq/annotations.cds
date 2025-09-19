using RfqService as service from '../../srv/rfq/rfq-service';
using from '../../db/rfq.shema';
using from '@sap/cds/common';


annotate service.RfqRequest with @(
  UI.LineItem                               : [

    {
      $Type         : 'UI.DataFieldWithIntentBasedNavigation',
      Label         : '{i18n>RequestForQuotation}',
      SemanticObject: 'comparerfq',
      Action        : 'manage',
      Value         : RequestForQuotation,
    },
    {
      $Type: 'UI.DataField',
      Value: RequestForQuotation_Text,
      Label: '{i18n>RfqDescription}',
    },
    {
      $Type: 'UI.DataField',
      Value: CompanyCode_CompanyCode,
      Label: '{i18n>CompanyCode}',
    },
    {
      $Type: 'UI.DataField',
      Value: PurchasingOrganization,
      Label: '{i18n>PurchasingOrganization}',
    },
    {
      $Type: 'UI.DataField',
      Value: PurchasingGroup,
      Label: '{i18n>PurchasingGroup}',
    },
    {
      $Type: 'UI.DataField',
      Value: TargetAmount,
      Label: '{i18n>TargetAmount}',
    },
    {
      $Type: 'UI.DataField',
      Value: RFQLifecycleStatus,
      Label: '{i18n>RfqLifecycleStatus}',
    },
    {
      $Type: 'UI.DataField',
      Value: ApplyBy,
      Label: '{i18n>ApplyBy}',
    },
    {
      $Type: 'UI.DataField',
      Value: createdAt,
    },
    {
      $Type              : 'UI.DataFieldForAction',
      Label              : '{i18n>Copy}',
      Action             : 'RfqService.RfqCopy',
      ![@UI.IsCopyAction]: true,
    },


  ],
  UI.Facets                                 : [
    {
      $Type : 'UI.CollectionFacet',
      Label : '{i18n>GeneralDetails2}',
      ID    : 'Generaldetails',
      Facets: [
        {
          $Type : 'UI.ReferenceFacet',
          Label : '{i18n>BasicData}',
          ID    : 'BasicData',
          Target: '@UI.FieldGroup#BasicData',
        },
        {
          $Type : 'UI.ReferenceFacet',
          Label : '{i18n>ImportantDates}',
          ID    : 'ImportantDates',
          Target: '@UI.FieldGroup#ImportantDates',
        },
        {
          $Type : 'UI.ReferenceFacet',
          Label : '{i18n>Organisation}',
          ID    : 'Organisation',
          Target: '@UI.FieldGroup#Organisation',
        },
      ],
    },
    {
      $Type : 'UI.ReferenceFacet',
      Label : '{i18n>DeliveryAndPaymentTerms}',
      ID    : 'DeliveryandPaymentterms',
      Target: '@UI.FieldGroup#DeliveryandPaymentterms',
    },
    {
      $Type : 'UI.ReferenceFacet',
      Label : '{i18n>Items}',
      ID    : 'Items',
      Target: 'toRFQItem/@UI.LineItem#Items1',
    },
    {
      $Type : 'UI.ReferenceFacet',
      Label : '{i18n>Bidders}',
      ID    : 'Bidders',
      Target: 'toBidders/@UI.LineItem#Bidders',
    },
    {
      $Type : 'UI.ReferenceFacet',
      Label : '{i18n>OutputDetails}',
      ID    : 'OutputDetails',
      Target: 'toOutputDetails/@UI.LineItem#OutputDetailsTable',
    },
    {
      $Type : 'UI.ReferenceFacet',
      Label : '{i18n>Quotations}',
      ID    : 'Quotations',
      Target: 'toSupplierQuotation/@UI.LineItem#Quotations',
    },
    {
      $Type : 'UI.ReferenceFacet',
      Label : '{i18n>Notes}',
      ID    : 'Notes',
      Target: 'toNotes/@UI.LineItem#Notes',
    }
  ],

  UI.FieldGroup #DeliveryandPaymentterms    : {
    $Type: 'UI.FieldGroupType',
    Data : [
      {
        $Type: 'UI.DataField',
        Value: PaymentTerms_PaymentTermskey,
        Label: '{i18n>PaymentTermskey}',
      },
      {
        $Type: 'UI.DataField',
        Value: CashDiscount1Days,
        Label: '{i18n>CashDiscountDays1}',
      },
      {
        $Type: 'UI.DataField',
        Value: CashDiscount1Percent,
        Label: '{i18n>DiscPercent1}',
      },
      {
        $Type: 'UI.DataField',
        Value: CashDiscount2Days,
        Label: '{i18n>CashDiscountDays2}',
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
      {
        $Type: 'UI.DataField',
        Value: TargetAmount,
        Label: '{i18n>TargetValue}',
      },
      {
        $Type: 'UI.DataField',
        Value: DocumentCurrency_code,
      },
      {
        $Type: 'UI.DataField',
        Value: IncotermsVersion,
        Label: '{i18n>IncotermsVersion}',
      },
      {
        $Type: 'UI.DataField',
        Value: IncotermsClassification,
        Label: '{i18n>Incoterms}',
      },
      {
        $Type: 'UI.DataField',
        Value: IncotermsLocation1,
        Label: '{i18n>IncotermsLocation1}',
      },
      {
        $Type: 'UI.DataField',
        Value: IncotermsLocation2,
        Label: '{i18n>IncotermsLocation2}',
      },

    ],
  },
  UI.SelectionFields                        : [
    RequestForQuotation,
    RFQLifecycleStatus,
    CompanyCode_CompanyCode,
    PurchasingOrganization,
    PurchasingGroup,
    CorrespncInternalReference,
    ApplyBy,
  ],
  UI.FieldGroup #Items                      : {
    $Type: 'UI.FieldGroupType',
    Data : [],
  },
  UI.FieldGroup #BasicData                  : {
    $Type: 'UI.FieldGroupType',
    Data : [
      {
        $Type: 'UI.DataField',
        Value: RequestForQuotation,
        Label: '{i18n>RequestForQuotation}',
      },
      {
        $Type: 'UI.DataField',
        Value: RequestForQuotation_Text,
        Label: '{i18n>RfqDescription}',
      },
      {
        $Type: 'UI.DataField',
        Value: CorrespncInternalReference,
        Label: '{i18n>InternalReference}',
      },
      {
        $Type: 'UI.DataField',
        Value: Language_key_code,
      },
      {
        $Type: 'UI.DataField',
        Value: RFQLifecycleStatus,
        ![@UI.Hidden],
      },
    ],
  },
  UI.FieldGroup #ImportantDates             : {
    $Type: 'UI.FieldGroupType',
    Data : [
      {
        $Type: 'UI.DataField',
        Value: ApplyBy,
        Label: '{i18n>ApplyBy}',
      },
      {
        $Type: 'UI.DataField',
        Value: QuotationDeadline,
        Label: '{i18n>QuotationDeadline}',
      },
      {
        $Type: 'UI.DataField',
        Value: BindingPeriodValidityEndDate,
        Label: '{i18n>BindingPeriodValidityEnd}',
      },
    ],
  },
  UI.FieldGroup #Organisation               : {
    $Type: 'UI.FieldGroupType',
    Data : [
      {
        $Type: 'UI.DataField',
        Value: PurchasingGroup,
        Label: '{i18n>PurchasingGroup}',
      },
      {
        $Type: 'UI.DataField',
        Value: PurchasingOrganization,
        Label: '{i18n>PurchasingOrganization}',
      },
      {
        $Type: 'UI.DataField',
        Value: CompanyCode_CompanyCode,
        Label: '{i18n>CompanyCode}',
      },
    ],
  },
  UI.Identification                         : [{
    $Type : 'UI.DataFieldForAction',
    Action: 'RfqService.EntityContainer/Complete',
    Label : '{i18n>Complete}',
  }, ],
  UI.DataPoint #RequestForQuotation         : {
    $Type: 'UI.DataPointType',
    Value: RequestForQuotation,
    Title: '{i18n>RequestForQuotation}',
  },
  UI.DataPoint #RequestForQuotationName     : {
    $Type: 'UI.DataPointType',
    Value: RequestForQuotationName,
    Title: '{i18n>RequestForQuotationName}',
  },
  UI.DataPoint #RequestForQuotation_Text    : {
    $Type: 'UI.DataPointType',
    Value: RequestForQuotation_Text,
    Title: '{i18n>RequestForQuotation_Text}',
  },
  UI.HeaderFacets                           : [

    {
      $Type : 'UI.ReferenceFacet',
      ID    : 'rfqheadersection',
      Target: '@UI.FieldGroup#rfqheadersection',
    },
    {
      $Type : 'UI.ReferenceFacet',
      ID    : 'RFQLifecycleStatus',
      Target: '@UI.DataPoint#RFQLifecycleStatus',
    },
    {
      $Type : 'UI.ReferenceFacet',
      ID    : 'TargetAmount',
      Target: '@UI.DataPoint#TargetAmount',
    },
    {
      $Type : 'UI.ReferenceFacet',
      ID    : 'QuotationDeadline',
      Target: '@UI.DataPoint#QuotationDeadline',
    },
  ],
  UI.HeaderInfo                             : {
    Title         : {
      $Type: 'UI.DataField',
      Value: RequestForQuotation,
    },
    TypeName      : '',
    TypeNamePlural: '',
    TypeImageUrl  : 'sap-icon://accelerated',
    Description   : {
      $Type: 'UI.DataField',
      Value: ID,
    },
  },
  UI.DataPoint #RFQLifecycleStatus          : {
    $Type: 'UI.DataPointType',
    Value: RFQLifecycleStatus,
    Title: '{i18n>Status}',
  },
  UI.DataPoint #TargetAmount                : {
    $Type: 'UI.DataPointType',
    Value: TargetAmount,
    Title: '{i18n>TargetAmount}',
  },

  UI.DataPoint #QuotationDeadline           : {
    $Type: 'UI.DataPointType',
    Value: QuotationDeadline,
    Title: '{i18n>Quotationdeadline}',
  },
  UI.FieldGroup #rfqheadersection           : {
    $Type: 'UI.FieldGroupType',
    Data : [
      {
        $Type: 'UI.DataField',
        Value: createdBy,
      },
      {
        $Type: 'UI.DataField',
        Value: createdAt,
      },
      {
        $Type: 'UI.DataField',
        Value: RFQPublishingDate,
        Label: '{i18n>PublishingDate}',
      },
      {
        $Type: 'UI.DataField',
        Value: ApproverName,
        Label: '{i18n>ApproverName}',
      },
    ],
  },
  UI.SelectionPresentationVariant #tableView: {
    $Type              : 'UI.SelectionPresentationVariantType',
    PresentationVariant: {
      $Type         : 'UI.PresentationVariantType',
      Visualizations: ['@UI.LineItem',
      ],
    },
    SelectionVariant   : {
      $Type        : 'UI.SelectionVariantType',
      SelectOptions: [],
    },
    Text               : 'Table View',
  },
);


annotate service.OutputDetails with @(
  UI.LineItem #OutputDetailsTable: [
    {
      $Type: 'UI.DataField',
      Value: OutputID,
      Label: '{i18n>OutputId}',
    },
    {
      $Type: 'UI.DataField',
      Value: Log,
      Label: '{i18n>Log}',
    },
    {
      $Type: 'UI.DataField',
      Value: Stratus,
      Label: '{i18n>Status}',
    },
    {
      $Type: 'UI.DataField',
      Value: DispatchTime,
      Label: '{i18n>DispatchTime}',
    },
    {
      $Type: 'UI.DataField',
      Value: OutputType,
      Label: '{i18n>OutputType}',
    },
    {
      $Type: 'UI.DataField',
      Value: Role,
      Label: '{i18n>Role}',
    },
    {
      $Type: 'UI.DataField',
      Value: Recipient,
      Label: '{i18n>Recipient}',
    },
    {
      $Type: 'UI.DataField',
      Value: Channel,
      Label: '{i18n>Channel}',
    },
    {
      $Type: 'UI.DataField',
      Value: FormLanguage,
      Label: '{i18n>FormLanguage}',
    },
    {
      $Type: 'UI.DataField',
      Value: FormTemplate,
      Label: '{i18n>FormTemplate}',
    },
    {
      $Type: 'UI.DataField',
      Value: ChangedOn,
      Label: '{i18n>ChangedAt}',
    },
    {
      $Type: 'UI.DataField',
      Value: FromCountry,
      Label: '{i18n>FromCountry}',
    },
    {
      $Type: 'UI.DataField',
      Value: Attachment,
      Label: '{i18n>Attachment}',
    },
    {
      $Type: 'UI.DataField',
      Value: Display,
      Label: '{i18n>Display}',
    },
    {
      $Type: 'UI.DataField',
      Value: Details,
      Label: '{i18n>Details}',
    },


  ],
  Capabilities.Insertable        : false,
  Capabilities.Deletable         : false

);

annotate service.RfqRequest with {
  PurchasingGroup @(
    Common.FieldControl            : #Mandatory,
    Common.Label                   : '{i18n>PurchasingGroup}',
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'PurchaseGroups',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: PurchasingGroup,
        ValueListProperty: 'PurchaseGrp',
      }, ],
      Label         : '{i18n>PurchaseGroups}',
    },
    Common.ValueListWithFixedValues: false,
  )
};

annotate service.RfqRequest with {
  PurchasingOrganization @(
    Common.FieldControl            : #Mandatory,
    Common.Label                   : '{i18n>PurchasingOrganization}',
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'PurchaseOrganizations',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: PurchasingOrganization,
        ValueListProperty: 'PurchaseOrg',
      }, ],
      Label         : '{i18n>PurchasingOrganisation}',
    },
    Common.ValueListWithFixedValues: false,
  )
};

annotate service.RfqRequest with {
  RequestForQuotation @Common.Label: '{i18n>RequestForQuotation}'
};

annotate service.RfqRequest with {
  RFQLifecycleStatus @Common.Label: '{i18n>RfqLifecycleStatus}'
};

annotate service.RfqRequest with {
  CompanyCode @(
    Common.Label                   : '{i18n>CompanyCode}',
    Common.FieldControl            : #Mandatory,
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'CompanyCodes',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: CompanyCode_CompanyCode,
        ValueListProperty: 'CompanyCode',
      }, ],
      Label         : '{i18n>CompanyCode}',
    },
    Common.ValueListWithFixedValues: false,
  )
};

annotate service.RfqRequest with {
  CorrespncInternalReference @Common.Label: '{i18n>InternalReference}'
};

annotate service.RfqRequest with {
  ApplyBy @Common.Label: '{i18n>ApplyBy}'
};

annotate service.RFQItem with @(

  UI.LineItem #Items1              : [
    {
      $Type: 'UI.DataField',
      Value: toRFQ.NoteTypeListText,
      Label: '{i18n>ShortText}',
    },
    {
      $Type: 'UI.DataField',
      Value: Material,
      Label: '{i18n>Material}',
    },
    {
      $Type: 'UI.DataField',
      Value: MaterialGroup,
      Label: '{i18n>MaterialGroup}',
    },
    {
      $Type: 'UI.DataField',
      Value: Plant,
      Label: '{i18n>Plant}',
    },
    {
      $Type: 'UI.DataField',
      Value: OrderQuantityUnit,
      Label: '{i18n>Quantity}',
    },
    {
      $Type: 'UI.DataField',
      Value: ScheduleLineDeliveryDate,
      Label: '{i18n>DeliveryDate}',
    },
    {
      $Type: 'UI.DataField',
      Value: IsInfoRecordUpdated,
      Label: '{i18n>InfoRecordUpdate}',
    },
  ],
  UI.Facets                        : [
    {
      $Type : 'UI.ReferenceFacet',
      Label : '{i18n>GeneralInformation}',
      ID    : 'GeneralInformation',
      Target: '@UI.FieldGroup#GeneralInformation',
    },
    {
      $Type : 'UI.ReferenceFacet',
      Label : '{i18n>DeliveryAddress}',
      ID    : 'DeliveryAddress',
      Target: '@UI.FieldGroup#DeliveryAddress',
    },
    {
      $Type : 'UI.ReferenceFacet',
      Label : '{i18n>Notes}',
      ID    : 'Notes',
      Target: 'toItemNotes/@UI.LineItem#Notes',
    },
  ],
  UI.FieldGroup #GeneralInformation: {
    $Type: 'UI.FieldGroupType',
    Data : [
      {
        $Type: 'UI.DataField',
        Value: toRFQ.toRFQItem.Material,
        Label: '{i18n>Material}',
      },
      {
        $Type: 'UI.DataField',
        Value: toRFQ.NoteTypeListText,
        Label: '{i18n>ShortText}',
      },
      {
        $Type: 'UI.DataField',
        Value: toRFQ.toRFQItem.MaterialGroup,
        Label: '{i18n>MaterialGroup}',
      },
      {
        $Type: 'UI.DataField',
        Value: toRFQ.toRFQItem.Plant,
        Label: '{i18n>Plant}',
      },
      {
        $Type: 'UI.DataField',
        Value: toRFQ.toRFQItem.IsInfoRecordUpdated,
        Label: '{i18n>InfoRecordUpdated}',
      },
      {
        $Type: 'UI.DataField',
        Value: toRFQ.toRFQItem.ScheduleLineDeliveryDate,
        Label: '{i18n>ScheduleLineDeliveryDate}',
      },
      {
        $Type: 'UI.DataField',
        Value: toRFQ.toRFQItem.ScheduleLineOrderQuantity,
        Label: '{i18n>ScheduleLineOrderQuantity}',
      },
      {
        $Type: 'UI.DataField',
        Value: toRFQ.toRFQItem.OrderQuantityUnit,
        Label: '{i18n>OrderQuantityUnit}',
      },
    ],
  },
  UI.FieldGroup #DeliveryAddress   : {
    $Type: 'UI.FieldGroupType',
    Data : [
      {
        $Type: 'UI.DataField',
        Value: toRFQ.FullName,
        Label: '{i18n>Name}',
      },

      {
        $Type: 'UI.DataField',
        Value: Country_code,
      },
      {
        $Type: 'UI.DataField',
        Value: City,
        Label: '{i18n>City}',
      },
      {
        $Type: 'UI.DataField',
        Value: ManualDeliveryAddressID,
        Label: '{i18n>StreethouseNumber}',
      },
      {
        $Type: 'UI.DataField',
        Value: toRFQ.toRFQItem.PhoneNumber,
        Label: '{i18n>PhoneNumber}',
      },
      {
        $Type: 'UI.DataField',
        Value: toRFQ.toRFQItem.EmailID,
        Label: '{i18n>EmailId}',
      },
    ],
  },
  UI.HeaderInfo                    : {
    Title         : {
      $Type: 'UI.DataField',
      Value: toRFQ.FullName,
    },
    TypeName      : '',
    TypeNamePlural: '',
    Description   : {
      $Type: 'UI.DataField',
      Value: toRFQ_ID,
    },
  },

);


annotate service.SupplierQuotation with @(
  UI.LineItem #Quotations1: [
    {
      $Type: 'UI.DataField',
      Value: SupplierQuotation,
      Label: '{i18n>SupplierQuotation}',
    },
    {
      $Type: 'UI.DataField',
      Value: toSupplier.Supplier,
      Label: '{i18n>Supplier}',
    },
    {
      $Type: 'UI.DataField',
      Value: TotalNetAmount,
      Label: '{i18n>TotalNetAmount}',
    },
    {
      $Type: 'UI.DataField',
      Value: QtnLifecycleStatus,
      Label: '{i18n>Status}',
    },
    {
      $Type: 'UI.DataField',
      Value: QuotationSubmissionDate,
      Label: '{i18n>SubmissionDate}',
    },
  ],
  UI.LineItem #Quotations : [
    {
      $Type: 'UI.DataField',
      Value: SupplierQuotation,
      Label: '{i18n>SupplierQuotation}',
    },
    {
      $Type: 'UI.DataField',
      Value: toSupplier.Supplier,
      Label: '{i18n>Supplier}',
    },
    {
      $Type: 'UI.DataField',
      Value: QtnLifecycleStatus,
      Label: '{i18n>Status}',
    },
    {
      $Type: 'UI.DataField',
      Value: QuotationSubmissionDate,
      Label: '{i18n>QuotationSubmissionDate}',
    },
  ],
);

annotate service.RfqRequest with {
  DocumentCurrency @(
    Common.ValueListWithFixedValues: false,
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'Currencies',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: DocumentCurrency_code,
        ValueListProperty: 'code',
      }, ],
      Label         : '{i18n>Currency}',
    },
  )
};


annotate service.Attachmentsrfq with @(UI.LineItem #tableMacro: []);

annotate service.Notes with @(UI.LineItem #Notes: [
  {
    $Type: 'UI.DataField',
    Value: Languagekey,
    Label: '{i18n>LanguageKey}',
  },
  {
    $Type: 'UI.DataField',
    Value: Text,
    Label: '{i18n>Text}',
  },
  {
    $Type : 'UI.DataFieldForAction',
    Action: 'RfqService.EntityContainer/addNote',
    Label : '{i18n>AddNote}',
  },


]);

annotate service.Notes with {
  Languagekey @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'Languages',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: Languagekey,
        ValueListProperty: 'name',
      }, ],
      Label         : '{i18n>Languages}',
    },
    Common.ValueListWithFixedValues: true
  )
};

annotate service.Bidders with @(
  UI.LineItem #Bidders  : [
    {
      $Type: 'UI.DataField',
      Value: Supplier,
      Label: '{i18n>Supplier}',
    },
    {
      $Type: 'UI.DataField',
      Value: Address,
      Label: '{i18n>Address}',
    },
    {
      $Type: 'UI.DataField',
      Value: Country,
      Label: '{i18n>Country1}',
    },
    {
      $Type: 'UI.DataField',
      Value: Email,
      Label: '{i18n>Email}',
    },
    {
      $Type : 'UI.DataFieldForAction',
      Action: 'RfqService.EntityContainer/SupplierMarketAssessment',
      Label : '{i18n>SupplierMarketAssessment}',
    },
    {
      $Type            : 'UI.DataField',
      Value            : BidderResponseStatus,
      Label            : '{i18n>RfqNegotiationStatus}',
      ![@UI.Importance]: #High,
      Criticality      : 2

    },
    {
      $Type : 'UI.DataFieldForAction',
      Action: 'RfqService.DeclineRFQ',
      Label : 'DeclineRFQ',
    }

  ],
  UI.Facets             : [{
    $Type : 'UI.ReferenceFacet',
    Label : '{i18n>Bidders}',
    ID    : 'Bidders',
    Target: '@UI.FieldGroup#Bidders',
  }, ],
  UI.FieldGroup #Bidders: {
    $Type: 'UI.FieldGroupType',
    Data : [
      {
        $Type: 'UI.DataField',
        Value: Supplier,
        Label: '{i18n>Supplier}',
      },
      {
        $Type               : 'UI.DataField',
        Value               : Address,
        Label               : '{i18n>Address}',
        @Common.FieldControl: #ReadOnly
      },
      {
        $Type               : 'UI.DataField',
        Value               : Country,
        Label               : '{i18n>Country1}',
        @Common.FieldControl: #ReadOnly,
      },
      {
        $Type: 'UI.DataField',
        Value: Email,
        Label: '{i18n>Email}',
      },
    ],
  },
);


annotate service.Bidders with {
  Supplier @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'Suppliers',
      Parameters    : [
        {
          $Type            : 'Common.ValueListParameterInOut',
          LocalDataProperty: Supplier,
          ValueListProperty: 'Supplier',
        },
        {
          $Type            : 'Common.ValueListParameterOut',
          ValueListProperty: 'PurchaseOrganization',
          LocalDataProperty: PurchaseOrganization,
        },
        {
          $Type            : 'Common.ValueListParameterOut',
          ValueListProperty: 'name',
          LocalDataProperty: name,
        },
        {
          $Type            : 'Common.ValueListParameterOut',
          ValueListProperty: 'Address',
          LocalDataProperty: Address,
        },
        {
          $Type            : 'Common.ValueListParameterOut',
          ValueListProperty: 'PhoneNumber',
          LocalDataProperty: PhoneNumber,
        },
        {
          $Type            : 'Common.ValueListParameterOut',
          ValueListProperty: 'MobileNumber',
          LocalDataProperty: MobileNumber,
        },
        {
          $Type            : 'Common.ValueListParameterOut',
          ValueListProperty: 'Email',
          LocalDataProperty: Email,
        },
        {
          $Type            : 'Common.ValueListParameterOut',
          ValueListProperty: 'Country',
          LocalDataProperty: Country,
        },
      ],
      Label         : '{i18n>Suppliers}',
    },
    Common.ValueListWithFixedValues: false
  )
};


annotate service.RfqRequest with {
  Language_key @(
    Common.FieldControl            : #Mandatory,
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'Languages',
      Parameters    : [
        {
          $Type            : 'Common.ValueListParameterInOut',
          LocalDataProperty: Language_key_code,
          ValueListProperty: 'name',
        },
        {
          $Type            : 'Common.ValueListParameterDisplayOnly',
          ValueListProperty: 'code',
        },
      ],
      Label         : '{i18n>Languages}',
    },
    Common.ValueListWithFixedValues: false,
  )
};

annotate service.ItemNotes with @(UI.LineItem #Notes: [
  {
    $Type: 'UI.DataField',
    Value: Languagekey,
    Label: '{i18n>LanguageKey1}',
  },
  {
    $Type: 'UI.DataField',
    Value: Text,
    Label: '{i18n>Text}',
  },
  {
    $Type : 'UI.DataFieldForAction',
    Action: 'RfqService.EntityContainer/addNote',
    Label : '{i18n>AddNote}',
  },
]);

annotate service.RFQItem with {
  Material @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'Material',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: Material,
        ValueListProperty: 'Name',
      }, ],
      Label         : '{i18n>Material}',
    },
    Common.ValueListWithFixedValues: true
  )
};

annotate service.RFQItem with {
  ScheduleLineOrderQuantity @Common.Text: {
    $value                : OrderQuantityUnit,
    ![@UI.TextArrangement]: #TextLast
  }
};

annotate service.RfqRequest with {
  FullName @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'LocationName',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: FullName,
        ValueListProperty: 'Name',
      }, ],
      Label         : '{i18n>Location}',
    },
    Common.ValueListWithFixedValues: true
  )
};

annotate service.RfqRequest with {

  toPaymentTermsValueHelp @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'PaymentTerms',
      Parameters    : [
        {
          $Type            : 'Common.ValueListParameterInOut',
          LocalDataProperty: toPaymentTermsValueHelp.PaymentTermskey,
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
          LocalDataProperty: CashDiscount1Days,
        },
        {
          $Type            : 'Common.ValueListParameterOut',
          ValueListProperty: 'CashDiscount1Percent',
          LocalDataProperty: CashDiscount1Percent,
        },
        {
          $Type            : 'Common.ValueListParameterOut',
          ValueListProperty: 'CashDiscount2Days',
          LocalDataProperty: CashDiscount2Days,
        },
        {
          $Type            : 'Common.ValueListParameterOut',
          ValueListProperty: 'CashDiscount2Percent',
          LocalDataProperty: CashDiscount2Percent,
        },
        {
          $Type            : 'Common.ValueListParameterOut',
          ValueListProperty: 'NetPaymentDays',
          LocalDataProperty: NetPaymentDays,
        },
      ],
    },
    Common.ValueListWithFixedValues: false
  )
};

annotate service.RfqRequest with {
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
          LocalDataProperty: CashDiscount1Days,
        },
        {
          $Type            : 'Common.ValueListParameterOut',
          ValueListProperty: 'CashDiscount1Percent',
          LocalDataProperty: CashDiscount1Percent,
        },
        {
          $Type            : 'Common.ValueListParameterOut',
          ValueListProperty: 'CashDiscount2Days',
          LocalDataProperty: CashDiscount2Days,
        },
        {
          $Type            : 'Common.ValueListParameterOut',
          ValueListProperty: 'CashDiscount2Percent',
          LocalDataProperty: CashDiscount2Percent,
        },
        {
          $Type            : 'Common.ValueListParameterOut',
          ValueListProperty: 'NetPaymentDays',
          LocalDataProperty: NetPaymentDays,
        },
      ],
    },
    Common.ValueListWithFixedValues: false
  )
};

annotate service.NegotiationItem with @(
  UI.LineItem #tableView                    : [
    {
      $Type: 'UI.DataField',
      Value: PrIdId,
      Label: '{i18n>Pr}',
    },
    {
      $Type: 'UI.DataField',
      Label: '{i18n>RequestForQuotation}',
      Value: RequestForQuotation,
    },
    {
      $Type: 'UI.DataField',
      Value: RfqTemplateIdId,
      Label: '{i18n>RfqEta}',
    },
    {
      $Type: 'UI.DataField',
      Value: LineItemNumber,
      Label: '{i18n>LineItemNumber}',
    },
    {
      $Type: 'UI.DataField',
      Value: BuyerCounterOffer,
      Label: '{i18n>BuyersCounterOffer}',
    },
    {
      $Type: 'UI.DataField',
      Value: BuyerRemarks,
      Label: '{i18n>BuyerRemarks}',
    },
    {
      $Type: 'UI.DataField',
      Value: FinalPrice,
      Label: '{i18n>FinalPrice}',
    },
    {
      $Type: 'UI.DataField',
      Value: SupplierRemarks,
      Label: '{i18n>Remarks}',
    },
    {
      $Type: 'UI.DataField',
      Value: OfferAcceptanceStatus,
      Label: '{i18n>OfferAcceptanceStatus}',
    },
    {
      $Type: 'UI.DataField',
      Value: NegotiationStatus,
      Label: '{i18n>NegotiationStatus}',
    },

  ],
  UI.SelectionPresentationVariant #tableView: {
    $Type              : 'UI.SelectionPresentationVariantType',
    PresentationVariant: {
      $Type         : 'UI.PresentationVariantType',
      Visualizations: ['@UI.LineItem#tableView',
      ],
    },
    SelectionVariant   : {
      $Type        : 'UI.SelectionVariantType',
      SelectOptions: [],
    },
    Text               : '{i18n>NegotiationItem}',
  }
);
