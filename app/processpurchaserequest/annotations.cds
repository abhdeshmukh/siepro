using PurchaseRequestService as service from '../../srv/purchaserequest/purchaserequest-service';

annotate service.LineItemWisePurchaseRequest with @(
  UI.FieldGroup #GeneratedGroup: {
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
        Label: 'Status',
        Value: Status,
      },
    ],
  },
  UI.Facets                    : [{
    $Type : 'UI.ReferenceFacet',
    ID    : 'GeneratedFacet1',
    Label : 'General Information',
    Target: '@UI.FieldGroup#GeneratedGroup',
  }, ],
  UI.LineItem                  : [
    {
      $Type         : 'UI.DataFieldWithIntentBasedNavigation',
      Label         : '{i18n>PurchaseRequisitionNumber}',
      SemanticObject: 'purchaserequest',
      Action        : 'manage',
      Value         : ID,
    },

    {
      $Type: 'UI.DataField',
      Value: LineItemID,
      Label: '{i18n>Lineitemid}',
    },
    {
      $Type: 'UI.DataField',
      Value: MaterialCode,
      Label: '{i18n>MaterialId}',
    },
    {
      $Type: 'UI.DataField',
      Value: ServiceCategory_MaterialGroup,
      Label: '{i18n>MaterialGroup}',
    },
    {
      $Type: 'UI.DataField',
      Value: Quantity,
      Label: '{i18n>Quantity}',
    },
    {
      $Type: 'UI.DataField',
      Value: Budget,
      Label: '{i18n>TotalValue}',
    },
    {
      $Type: 'UI.DataField',
      Value: PlantCode,
      Label: '{i18n>Plant}',
    },
    {
      $Type: 'UI.DataField',
      Value: PoStatus,
      Label: '{i18n>ProcessingStatus}',
    },
    {
      $Type: 'UI.DataField',
      Value: DeliveryDate,
      Label: '{i18n>DeliveryDate}',
    },
    {
      $Type: 'UI.DataField',
      Value: VendorName,
      Label: '{i18n>FixedSupplier}',
    },

  ],
  UI.SelectionFields           : [
    ID,
    PlantCode,
    PurchasingGroup,
    PurchasingOrganization,
    MaterialCode,
    PoStatus,
    DeliveryDate,
    PrDate,
  ],
);

annotate service.LineItemDetails with @(
  UI.DataPoint #Budget: {Value: Budget, },
  UI.Chart #Budget    : {
    ChartType        : #Column,
    Measures         : [Budget, ],
    MeasureAttributes: [{
      DataPoint: '@UI.DataPoint#Budget',
      Role     : #Axis1,
      Measure  : Budget,
    }, ],
    Dimensions       : [Quantity, ],
  }
);

annotate service.LineItemWisePurchaseRequest with {
  Budget                 @Measures.ISOCurrency: Currency_code;
  ID                     @Common.Label        : '{i18n>PurchaseRequisitionNumber}';
  PlantCode              @Common.Label        : '{i18n>Plant}';
  PurchasingGroup        @Common.Label        : '{i18n>PurchasingGroup}';
  PurchasingOrganization @Common.Label        : '{i18n>PurchasingOrganization}';
  MaterialCode           @Common.Label        : '{i18n>MaterialGroup}';
  PoStatus               @(
    Common.Label                   : '{i18n>ProcessingStatus}',
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'ProcessingStatus',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: PoStatus,
        ValueListProperty: 'Code',
      }, ],
    },
    Common.ValueListWithFixedValues: true,
  );
  DeliveryDate           @Common.Label        : '{i18n>DeliveryDate}';
  VendorName             @Common.Label        : '{i18n>FixedSupplier}';
  MatlGroup              @Common.Label        : 'MatlGroup';
  PrDate                 @Common.Label        : '{i18n>RequisitionDate}';
};
