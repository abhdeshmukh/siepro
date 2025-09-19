using QesService as service from '../../srv/qes/qes-service';
using from '../../db/qes.schema';


annotate service.QesDetails with @(
  UI.FieldGroup #GeneratedGroup    : {
    $Type: 'UI.FieldGroupType',
    Data : [{
      $Type: 'UI.DataField',
      Label: '{i18n>WorkflowName}',
      Value: WorkflowName,
    }, ]
  },
  UI.FieldGroup #QES_BASIC_DETAILS : {
    $Type: 'UI.FieldGroupType',
    Data : [
      {
        $Type: 'UI.DataField',
        Value: QesBasicDetails_ProjectName,
        Label: '{i18n>ProjectName}',
      },
      {
        $Type: 'UI.DataField',
        Value: QesBasicDetails_ProjectId,
        Label: '{i18n>ProjectId}',
      },
      {
        $Type: 'UI.DataField',
        Value: QesBasicDetails_procurementType,
        Label: '{i18n>ProcurementType}',
      },
      {
        $Type: 'UI.DataField',
        Value: QesBasicDetails_OprCoOrStrgCoOrPOC,
        Label: '{i18n>Oprcostrgcopoc}',
      },
      {
        $Type: 'UI.DataField',
        Value: QesBasicDetails_BU,
        Label: '{i18n>Bu}',
      },
      {
        $Type: 'UI.DataField',
        Value: QesBasicDetails_SlIndiaLocation,
        Label: '{i18n>SlIndiaLocation}',
      },
      {
        $Type: 'UI.DataField',
        Value: QesBasicDetails_DeliveryLocation,
        Label: '{i18n>DeliveryLocation}',
      },
      {
        $Type: 'UI.DataField',
        Value: QesBasicDetails_DeliveryState,
        Label: '{i18n>DeliveryState}',
      },
      {
        $Type: 'UI.DataField',
        Value: CostCollectorType,
        Label: '{i18n>CostCollectorType}',
      },
      {
        $Type: 'UI.DataField',
        Value: QesBasicDetails_Commodity,
        Label: '{i18n>Commodity}',
      },
      {
        $Type: 'UI.DataField',
        Value: QesBasicDetails_ReasonForSingleSource,
        Label: '{i18n>ReasonForSingleSource}',
      },
      {
        $Type: 'UI.DataField',
        Value: QesBasicDetails_PurchaseVolumeBasis,
        Label: '{i18n>PurchaseVolumePvoBasis}',
      },
      {
        $Type: 'UI.DataField',
        Value: QesBasicDetails_EsnNumber,
        Label: '{i18n>EsnNumber}',
      },
      {
        $Type: 'UI.DataField',
        Value: QesBasicDetails_OtherEsnNumber,
        Label: '{i18n>OtherEsnNumber}',
      },
      {
        $Type: 'UI.DataField',
        Value: QesBasicDetails_ProductRequired,
        Label: '{i18n>ProductRequired}',
      },
      {
        $Type: 'UI.DataField',
        Value: QesBasicDetails_ProductSpecification,
        Label: '{i18n>ProductSpecification}',
      },
      {
        $Type: 'UI.DataField',
        Value: QesBasicDetails_ProjectCommercial,
        Label: '{i18n>ProjectCommercial}',
      },
      {
        $Type: 'UI.DataField',
        Value: QesBasicDetails_BuScmp,
        Label: '{i18n>BuScmp}',
      },
      {
        $Type: 'UI.DataField',
        Value: QesBasicDetails_GroupTechnical,
        Label: '{i18n>GroupTechnical}',
      },
      {
        $Type: 'UI.DataField',
        Value: QesBasicDetails_GroupCommercial,
        Label: '{i18n>GroupCommercial}',
      },
      {
        $Type: 'UI.DataField',
        Value: QesBasicDetails_isStockPurchase,
        Label: '{i18n>IsItAStock}',
      },
      {
        $Type: 'UI.DataField',
        Value: OrderNo,
        Label: '{i18n>OrderNo}',
      },
      {
        $Type: 'UI.DataField',
        Value: QesBasicDetails_WBSElement,
        Label: '{i18n>WbsElement}',
      },
      {
        $Type: 'UI.DataField',
        Value: QesBasicDetails_InvestmentOrder,
        Label: '{i18n>InvestmentOrderOther}',
      },
      {
        $Type: 'UI.DataField',
        Value: QesBasicDetails_ConsideredCost,
        Label: '{i18n>ConsideredCostOrderBooking}',
      },
      {
        $Type: 'UI.DataField',
        Value: QesBasicDetails_PipAchived,
        Label: '{i18n>PipAchievedin}',
      },
      {
        $Type: 'UI.DataField',
        Value: QesBasicDetails_NccCost,
        Label: '{i18n>NccCost}',
      },
      {
        $Type: 'UI.DataField',
        Value: QesBasicDetails_NetOfSaving,
        Label: '{i18n>NetOfSavingsConsidering}',
      },
      {
        $Type: 'UI.DataField',
        Value: QesBasicDetails_FinancialYearOfNegotiation,
        Label: '{i18n>FinancialYearOfNegotiation1}',
      },
      {
        $Type: 'UI.DataField',
        Value: QesBasicDetails_PipConsideringNcc,
        Label: '{i18n>PipConsideringNccin}',
      },
      {
        $Type: 'UI.DataField',
        Value: QesBasicDetails_Comments,
        Label: '{i18n>Comments}',
      },
    ]
  },


  UI.FieldGroup #GeneralDetails    : {
    $Type: 'UI.FieldGroupType',
    Data : [
      {
        $Type: 'UI.DataField',
        Value: QesFor,
        Label: '{i18n>QesFor}',
      },
      {
        $Type: 'UI.DataField',
        Label: '{i18n>QesType}',
        Value: QesType,
      },
      {
        $Type: 'UI.DataField',
        Label: '{i18n>PlannedDateOfPurchase}',
        Value: PlannedDateOfPurchaseOrderRelease,
      },
      {
        $Type: 'UI.DataField',
        Label: '{i18n>NatureOfQes}',
        Value: NatureOfQes,
      },
      {
        $Type        : 'UI.DataField',
        Value        : NatureOfService,
        Label        : '{i18n>NatureOfService}',
        ![@UI.Hidden]: {$edmJson: {$And: [
          {$Ne: [
            {$Path: 'NatureOfQes'},
            'Service'
          ]},
          {$Ne: [
            {$Path: 'NatureOfQes'},
            'MaterialandServices'
          ]}
        ]}}
      },
      {
        $Type        : 'UI.DataField',
        Value        : ReferenceQesNo,
        Label        : 'ReferenceQesNo',
        ![@UI.Hidden]: {$edmJson: {$Eq: [
          {$Path: 'QesType'},
          'New'
        ]}}
      },

    ],
  },
  UI.Facets                        : [
    {
      $Type : 'UI.CollectionFacet',
      ID    : 'GeneralDetailsTab',
      Label : '{i18n>GeneralDetails}',
      Facets: [
        {
          $Type : 'UI.ReferenceFacet',
          Target: '@UI.FieldGroup#GeneratedGroup',
        },
        {
          $Type : 'UI.ReferenceFacet',
          ID    : 'GeneralDetailsGroup',
          Label : '{i18n>GeneralDetails1}',
          Target: '@UI.FieldGroup#GeneralDetails',
        },
      ]
    },
    {
      $Type : 'UI.CollectionFacet',
      Label : '{i18n>QesDetails}',
      ID    : 'QESDETAILS',
      Facets: [
        {
          $Type : 'UI.ReferenceFacet',
          ID    : 'QES_BASIC_DETAILS',
          Target: '@UI.FieldGroup#QES_BASIC_DETAILS'
        },
        {
          $Type : 'UI.ReferenceFacet',
          Label : '{i18n>SupportingInformationComments}',
          ID    : 'QES_SUPPORTING_COMMENTS',
          Target: '@UI.FieldGroup#QES_SUPPORTING_COMMENTS',
        },
        {
          $Type : 'UI.ReferenceFacet',
          Label : '{i18n>SupportingInformationComments}',
          ID    : 'SupportingInformationComments',
          Target: '@UI.FieldGroup#SupportingInformationComments',
        },
      ]
    },
    {
      $Type : 'UI.ReferenceFacet',
      Label : '{i18n>NegotiationDetails}',
      ID    : 'i18nNegotiationDetails',
      Target: 'toNegotationDetails/@UI.LineItem#i18nNegotiationDetails',
    },
    {
      $Type : 'UI.ReferenceFacet',
      Label : '{i18n>CommodityDetails}',
      ID    : 'COMMODITYDETAILS',
      Target: 'toCommodityDetails/@UI.LineItem#i18nCommodityDetails',
    },
    {
      $Type : 'UI.ReferenceFacet',
      Label : '{i18n>ApprovalDetails}',
      ID    : 'APPROVALDETAILS1',
      Target: 'toQesApprovalDetails/@UI.LineItem#APPROVALDETAILS',
    },
  ],
  UI.LineItem                      : [
    {
      $Type: 'UI.DataField',
      Label: '{i18n>WorkflowName}',
      Value: WorkflowName,
    },
    {
      $Type: 'UI.DataField',
      Value: QesFor,
      Label: '{i18n>QesFor}',
    },
    {
      $Type: 'UI.DataField',
      Label: '{i18n>QesType}',
      Value: QesType,
    },
    {
      $Type: 'UI.DataField',
      Label: '{i18n>PlannedDateOfPurchase}',
      Value: PlannedDateOfPurchaseOrderRelease,
    },
    {
      $Type: 'UI.DataField',
      Value: ApplicableQESFormTemplate,
      Label: '{i18n>ApplicableQesFormTemplate}',
    },
    {
      $Type: 'UI.DataField',
      Label: '{i18n>NatureOfQes}',
      Value: NatureOfQes,
    },
    {
      $Type : 'UI.DataFieldForAnnotation',
      Target: '@Communication.Contact#contact',
      Label : '{i18n>ContactName}',
    },
  ],
  UI.FieldGroup #gen               : {
    $Type: 'UI.FieldGroupType',
    Data : [],
  },
  UI.FieldGroup #NEGOTIATIONDETAILS: {
    $Type: 'UI.FieldGroupType',
    Data : [],
  },
  UI.FieldGroup #COMMODITYDETAILS  : {
    $Type: 'UI.FieldGroupType',
    Data : [],
  },
  UI.FieldGroup #APPROVALDETAILS   : {
    $Type: 'UI.FieldGroupType',
    Data : [
      {
        $Type: 'UI.DataField',
        Value: toQesApprovalDetails.ApproverType,
        Label: '{i18n>ApproverType}',
      },
      {
        $Type: 'UI.DataField',
        Value: toQesApprovalDetails.ApproverSelection,
        Label: '{i18n>ApproverSelection}',
      },
      {
        $Type: 'UI.DataField',
        Value: toQesApprovalDetails.Remarks,
        Label: '{i18n>Remarks1}',
      },
      {
        $Type: 'UI.DataField',
        Value: toQesApprovalDetails.SelectedApproversDetails,
        Label: '{i18n>SelectedApproversDelegatee}',
      },
    ],
  },
  UI.FieldGroup #QESForm           : {
    $Type: 'UI.FieldGroupType',
    Data : [],
  },
  UI.FieldGroup #QESDETAIL         : {
    $Type: 'UI.FieldGroupType',
    Data : [],
  },
  UI.Identification                : [],
  Communication.Contact #contact   : {
    $Type: 'Communication.ContactType',
    fn   : QesFor,
  },
);


annotate service.QesVendorDetails with @(
  UI.LineItem #tableMacro : [
    {
      $Type: 'UI.DataField',
      Value: IsNewVendor,
      Label: '{i18n>NewVendor}',
    },
    {
      $Type               : 'UI.DataField',
      Value               : VendorCode,
      Label               : '{i18n>VendorCode}',
      @Common.FieldControl: #Mandatory
    },
    {
      $Type: 'UI.DataField',
      Value: SupplierName,
      Label: '{i18n>SupplierName}',
    },
    {
      $Type: 'UI.DataField',
      Value: VendorCity,
      Label: '{i18n>VendorCity}',
    },
    {
      $Type: 'UI.DataField',
      Value: VendorCountry,
      Label: '{i18n>VendorCountry}',
    },
    {
      $Type: 'UI.DataField',
      Value: VendorContactPerson,
      Label: '{i18n>VendorContactPerson}',
    },
    {
      $Type: 'UI.DataField',
      Value: VendorContactNo,
      Label: '{i18n>VendorContactNo}',
    },
    {
      $Type: 'UI.DataField',
      Value: OriginalCurrency_code,
    },
    {
      $Type               : 'UI.DataField',
      Value               : ConversionFactor,
      Label               : '{i18n>ConversionFactor}',
      @Common.FieldControl: #Mandatory
    },
    {
      $Type               : 'UI.DataField',
      Value               : GoodsOriginState,
      Label               : '{i18n>GoodsOriginState}',
      @Common.FieldControl: #Mandatory
    },
    {
      $Type               : 'UI.DataField',
      Value               : TechnialSpecificationComplled,
      Label               : '{i18n>TechnialSpecificationComplled}',
      @Common.FieldControl: #Mandatory
    },
    {
      $Type: 'UI.DataField',
      Value: FinalQuotationReference,
      Label: '{i18n>FinalQuotationReference}',
    },
    {
      $Type: 'UI.DataField',
      Value: QuotationDate,
      Label: '{i18n>QuotationDate}',
    },
    {
      $Type: 'UI.DataField',
      Value: Penalty,
      Label: 'Penalty',
    },
    {
      $Type: 'UI.DataField',
      Value: LiquidatedDamages,
      Label: '{i18n>LiquidatedDamages}',
    },
    {
      $Type: 'UI.DataField',
      Value: Warranty,
      Label: 'Warranty',
    },
    {
      $Type: 'UI.DataField',
      Value: ContractPerfomance,
      Label: '{i18n>ContractPerfomance}',
    },
    {
      $Type: 'UI.DataField',
      Value: VendorTermsOfPayment,
      Label: '{i18n>VendorTermsOfPayment}',
    },
    {
      $Type: 'UI.DataField',
      Value: VendorQTermsOfPayment,
      Label: '{i18n>VendorQuotedTermsOf}',
    },
    {
      $Type               : 'UI.DataField',
      Value               : FinalTermsOfPayment,
      Label               : '{i18n>FinalTermsOfPayment}',
      @Common.FieldControl: #Mandatory
    },
    {
      $Type: 'UI.DataField',
      Value: RemarksForCommercialTerms,
      Label: '{i18n>RemarksForCommercialTerms}',
    },
    {
      $Type: 'UI.DataField',
      Value: AdvancePercentage,
      Label: '{i18n>AdvancePercentage}',
    },
    {
      $Type: 'UI.DataField',
      Value: Advance,
      Label: '{i18n>Advance}',
    },
    {
      $Type               : 'UI.DataField',
      Value               : OriginalQPriceMaterial,
      Label               : '{i18n>OriginalQuotedPriceMaterial}',
      @Common.FieldControl: #Mandatory,
    },
    {
      $Type               : 'UI.DataField',
      Value               : OriginalQPriceServices,
      Label               : '{i18n>OriginalQuotedPriceServices}',
      @Common.FieldControl: #Mandatory
    },
    {
      $Type: 'UI.DataField',
      Value: OtherCost,
      Label: '{i18n>OtherCost}',
    },
    {
      $Type: 'UI.DataField',
      Value: OriginalQPriceTotal,
      Label: '{i18n>OriginalQuotedPriceTotal}',
    },
    {
      $Type: 'UI.DataField',
      Value: ReductionAchievedWithRefToQuotPrice,
      Label: '{i18n>ReductionAchievedWithRef}',
    },
    {
      $Type: 'UI.DataField',
      Value: ReductionAchievedWithRefToQuotPriceTotal,
      Label: '{i18n>ReductionAchievedWithRef1}',
    },
    {
      $Type: 'UI.DataField',
      Value: ID,
      Label: 'ID',
    },
    {
      $Type               : 'UI.DataField',
      Value               : DiscountedOrNegotiatedPriceMaterial,
      Label               : '{i18n>Discountednegotiatedpriceinrmaterialsupply}',
      @Common.FieldControl: #Mandatory
    },
    {
      $Type               : 'UI.DataField',
      Value               : DiscountedOrNegotiatedPriceService,
      Label               : '{i18n>DiscountedOrNegotiatedPrice}',
      @Common.FieldControl: #Mandatory
    },
    {
      $Type: 'UI.DataField',
      Value: DiscountedOrNegotiatedPriceServiceTotal,
      Label: '{i18n>DiscountedOrNegotiatedPrice1}',
    },
  ],
  UI.LineItem #tableMacro1: [],
  UI.LineItem #tableMacro2: [],
  UI.LineItem #tableMacro3: [
    {
      $Type: 'UI.DataField',
      Value: toVendorAdditionalDetails.toQesVendorDetails.toVendorAdditionalDetails.InternationalFrieght,
      Label: '{i18n>InternationalFrieghtinr}',
    },
    {
      $Type: 'UI.DataField',
      Value: toVendorAdditionalDetails.toQesVendorDetails.toVendorAdditionalDetails.CustomsDuty,
      Label: '{i18n>CustomsDutyinr}',
    },
    {
      $Type: 'UI.DataField',
      Value: toVendorAdditionalDetails.toQesVendorDetails.toVendorAdditionalDetails.CustomsClearenceCharge,
      Label: '{i18n>CustomsClearenceChargeinr}',
    },
    {
      $Type: 'UI.DataField',
      Value: toVendorAdditionalDetails.toQesVendorDetails.toVendorAdditionalDetails.Packing,
      Label: '{i18n>Packing}',
    },
    {
      $Type: 'UI.DataField',
      Value: toVendorAdditionalDetails.toQesVendorDetails.toVendorAdditionalDetails.GoodsAndServiceChargesMaterials,
      Label: '{i18n>GoodsAndServiceTaxgst1}',
    },
    {
      $Type: 'UI.DataField',
      Value: toVendorAdditionalDetails.toQesVendorDetails.toVendorAdditionalDetails.GoodsAndServiceChargesServices,
      Label: '{i18n>GoodsAndServiceTaxgst}',
    },
    {
      $Type: 'UI.DataField',
      Value: toVendorAdditionalDetails.toQesVendorDetails.toVendorAdditionalDetails.AnyOtherLevy,
      Label: '{i18n>AnyOtherLevy1}',
    },
    {
      $Type: 'UI.DataField',
      Value: toVendorAdditionalDetails.toQesVendorDetails.toVendorAdditionalDetails.DomesticFriegt,
      Label: '{i18n>DomesticFrieght}',
    },
    {
      $Type: 'UI.DataField',
      Value: toVendorAdditionalDetails.toQesVendorDetails.toVendorAdditionalDetails.toQesVendorDetails_ID,
      Label: '{i18n>VendordetailsId}',
    },
    {
      $Type: 'UI.DataField',
      Value: toVendorAdditionalDetails.Transitinsurance,
      Label: '{i18n>TransitInsuranceInr}',
    },
    {
      $Type: 'UI.DataField',
      Value: toVendorAdditionalDetails.toQesVendorDetails.toVendorAdditionalDetails.TotalPrice,
      Label: '{i18n>TotalPriceinr}',
    },
    {
      $Type: 'UI.DataField',
      Value: toVendorAdditionalDetails.toQesVendorDetails.toVendorAdditionalDetails.OtherCostAmount,
      Label: '{i18n>OtherCost1}',
    },
    {
      $Type: 'UI.DataField',
      Value: toVendorAdditionalDetails.toQesVendorDetails.toVendorAdditionalDetails.TotalPricePostLoading,
      Label: '{i18n>TotalPricePostLoading}',
    },
    {
      $Type: 'UI.DataField',
      Value: toVendorAdditionalDetails.toQesVendorDetails.toVendorAdditionalDetails.ExcludedAmount,
      Label: '{i18n>ExcludedAmountinr}',
    },
    {
      $Type: 'UI.DataField',
      Value: toVendorAdditionalDetails.toQesVendorDetails.toVendorAdditionalDetails.EvaluvationTotalPrice,
      Label: '{i18n>EvaluvationTotalPricecostTo}',
    },
  ],
  UI.LineItem #tableMacro4: [
    {
      $Type: 'UI.DataField',
      Value: toVendorOtherDetails.ReductionAchieved,
      Label: '{i18n>ReductionAchievedToReference}',
    },
    {
      $Type: 'UI.DataField',
      Value: toVendorOtherDetails.PriceFirm,
      Label: '{i18n>PriceFirmvariable}',
    },
    {
      $Type: 'UI.DataField',
      Value: toVendorOtherDetails.RemarkForCost,
      Label: '{i18n>RemarksForCostprice}',
    },
    {
      $Type: 'UI.DataField',
      Value: toQesDetails.SupplierApprovedBySiemensCustomer,
      Label: '{i18n>SupplierApprovedBySiemenscustomer}',
    },
    {
      $Type: 'UI.DataField',
      Value: toQesDetails.VendorPriceLevel,
      Label: '{i18n>VendorPriceLevel}',
    },
    {
      $Type: 'UI.DataField',
      Value: toQesDetails.VendorRecommended,
      Label: '{i18n>VendorRecommended}',
    },
    {
      $Type: 'UI.DataField',
      Value: toVendorOtherDetails.SplitOrderValue,
      Label: '{i18n>SplitOrderValue}',
    },
    {
      $Type: 'UI.DataField',
      Value: toVendorOtherDetails.RemarkForVendorRecommendation,
      Label: '{i18n>RemarkForVendorrecommendation}',
    },
    {
      $Type: 'UI.DataField',
      Value: toVendorOtherDetails.Commentss,
      Label: '{i18n>Comments}',
    },
    {
      $Type: 'UI.DataField',
      Value: toVendorOtherDetails.PoNumber,
      Label: '{i18n>PoNumber}',
    },

    {
      $Type: 'UI.DataField',
      Value: toVendorOtherDetails.toQesVendorDetails_ID,
      Label: '{i18n>VendordetailsId}',
    },

  ],
);

annotate service.CommodityDetails with {
  SystemEarthing             @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'SystemEarthing',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: SystemEarthing,
        ValueListProperty: 'Code',
      }, ],
    },
    Common.ValueListWithFixedValues: true,
  );
  VoltageGrade               @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'VoltageGrade',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: VoltageGrade,
        ValueListProperty: 'Code',
      }, ],
    },
    Common.ValueListWithFixedValues: true,
  );
  ConductorMaterial          @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'ConductorMaterial',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: ConductorMaterial,
        ValueListProperty: 'Code',
      }, ],
    },
    Common.ValueListWithFixedValues: true,
  );
  Insulation                 @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'Insulation',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: Insulation,
        ValueListProperty: 'Code',
      }, ],
    },
    Common.ValueListWithFixedValues: true,
  );
  Armoured                   @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'Armoured',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: Armoured,
        ValueListProperty: 'Code',
      }, ],
    },
    Common.ValueListWithFixedValues: true,
  );
  Armouring                  @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'Armouring',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: Armouring,
        ValueListProperty: 'Code',
      }, ],
    },
    Common.ValueListWithFixedValues: true,
  );
  InnerSheath                @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'InnerSheath',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: InnerSheath,
        ValueListProperty: 'Code',
      }, ],
    },
    Common.ValueListWithFixedValues: true,
  );
  OuterSheath                @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'OuterSheath',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: OuterSheath,
        ValueListProperty: 'Code',
      }, ],
    },
    Common.ValueListWithFixedValues: true,
  );
  Screening                  @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'Screening',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: Screening,
        ValueListProperty: 'Code',
      }, ],
    },
    Common.ValueListWithFixedValues: true,
  );
  MaterialAndSizeOfScreening @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'MaterialAndSizeOfScreening',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: MaterialAndSizeOfScreening,
        ValueListProperty: 'Code',
      }, ],
    },
    Common.ValueListWithFixedValues: true,
  );
}


annotate service.QesDetails : QesBasicDetails.Comments with @UI.MultiLineText: true;

annotate service.NegotiationDetails with @(UI.LineItem #i18nNegotiationDetails: [
  {
    $Type: 'UI.DataField',
    Value: vendorNumber,
    Label: '{i18n>vendorNumber}',
  },
  {
    $Type: 'UI.DataField',
    Value: RevisedPrice,
    Label: '{i18n>RevisedPrice}',
  },
  {
    $Type: 'UI.DataField',
    Value: Basis,
    Label: '{i18n>Basis}',
  },
  {
    $Type: 'UI.DataField',
    Value: DateOfNegotiation,
    Label: '{i18n>DateOfNegotiation}',
  },
  {
    $Type: 'UI.DataField',
    Value: Stage,
    Label: '{i18n>Stage}',
  },
  {
    $Type: 'UI.DataField',
    Value: SiemensParticipants,
    Label: '{i18n>SiemensParticipants}',
  },
  {
    $Type: 'UI.DataField',
    Value: VendorParticipants,
    Label: '{i18n>VendorParticipants}',
  },
  {
    $Type: 'UI.DataField',
    Value: NegotiationThrough,
    Label: '{i18n>NegotiationThrough}',
  },
  {
    $Type: 'UI.DataField',
    Value: Remarks,
    Label: '{i18n>Remarks}',
  }
]);

annotate service.QesDetails with {
  VendorRecommended                 @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'VendorrecommTypes',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: VendorRecommended,
        ValueListProperty: 'Code'
      }]
    },
    Common.ValueListWithFixedValues: true,
    Common.FieldControl            : #Mandatory,
  );

  VendorPriceLevel                  @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'VendorpricelevelTypes',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: VendorPriceLevel,
        ValueListProperty: 'Code'
      }]
    },
    Common.ValueListWithFixedValues: true
  );

  SupplierApprovedBySiemensCustomer @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'SupplierApprovedTypes',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: SupplierApprovedBySiemensCustomer,
        ValueListProperty: 'Code'
      }]
    },
    Common.ValueListWithFixedValues: true
  );

  CostCollectorType                 @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'CostCollectorTypes',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: CostCollectorType,
        ValueListProperty: 'Code'
      }]
    },
    Common.ValueListWithFixedValues: true,
    Common.FieldControl            : #Mandatory,
  );

  OrderNo                           @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'OrderNumbers',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: OrderNo,
        ValueListProperty: 'Code'
      }]
    },
    Common.ValueListWithFixedValues: true
  );
  QesFor                            @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'QesForTypes',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: QesFor,
        ValueListProperty: 'Code',
      }, ],
    },
    Common.ValueListWithFixedValues: true,
    Common.FieldControl            : #Mandatory,
  );

  QesType                           @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'QesTypes',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: QesType,
        ValueListProperty: 'Code',
      }, ],
    },
    Common.ValueListWithFixedValues: true,
    Common.FieldControl            : #Mandatory,
  );
  ApplicableQESFormTemplate         @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'ApplicableQESFormTemplates',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: ApplicableQESFormTemplate,
        ValueListProperty: 'Code',
      }, ],
    },
    Common.ValueListWithFixedValues: true,
  );
  NatureOfQes                       @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'NatureOfQesTypes',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: NatureOfQes,
        ValueListProperty: 'Code',
      }, ],
    },
    Common.ValueListWithFixedValues: true,
    Common.FieldControl            : #Mandatory,
  );
  NatureOfService                   @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'NatureOfService',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: NatureOfService,
        ValueListProperty: 'Code',
      }, ],
    },
    Common.ValueListWithFixedValues: true,
    Common.FieldControl            : #Mandatory,
  );
};

annotate service.QesDetails : QesBasicDetails.NetOfSaving with @Common.FieldControl: #ReadOnly;


annotate service.CommodityDetails with @(UI.LineItem #i18nCommodityDetails: [
  {
    $Type: 'UI.DataField',
    Value: SetNo,
    Label: '{i18n>SetNo}'
  },
  {
    $Type: 'UI.DataField',
    Value: NoOfCores,
    Label: '{i18n>NoOfCores}'
  },
  {
    $Type: 'UI.DataField',
    Value: CableSize,
    Label: '{i18n>CableSize}'
  },
  {
    $Type: 'UI.DataField',
    Value: SystemEarthing,
    Label: '{i18n>SystemEarthing}'
  },
  {
    $Type: 'UI.DataField',
    Value: VoltageGrade,
    Label: '{i18n>VoltageGrade}'
  },
  {
    $Type: 'UI.DataField',
    Value: ConductorMaterial,
    Label: '{i18n>ConductorMaterial}'
  },
  {
    $Type: 'UI.DataField',
    Value: Insulation,
    Label: '{i18n>Insulation}'
  },
  {
    $Type: 'UI.DataField',
    Value: Armoured,
    Label: '{i18n>Armoured}'
  },
  {
    $Type: 'UI.DataField',
    Value: Armouring,
    Label: '{i18n>Armouring}'
  },
  {
    $Type: 'UI.DataField',
    Value: InnerSheath,
    Label: '{i18n>InnerSheath}'
  },
  {
    $Type: 'UI.DataField',
    Value: OuterSheath,
    Label: '{i18n>OuterSheath}'
  },
  {
    $Type: 'UI.DataField',
    Value: Screening,
    Label: '{i18n>Screening}'
  },
  {
    $Type: 'UI.DataField',
    Value: MaterialAndSizeOfScreening,
    Label: '{i18n>MaterialAndSizeOfScreening}'
  },
  {
    $Type: 'UI.DataField',
    Value: AdditionInfo,
    Label: '{i18n>AdditionInfo}'
  },
  {
    $Type: 'UI.DataField',
    Value: Length,
    Label: '{i18n>Length}'
  },
  {
    $Type: 'UI.DataField',
    Value: UnitPrice,
    Label: '{i18n>UnitPrice}'
  }
]);


annotate service.QesDetails : QesBasicDetails.ProjectId with @(Common.FieldControl: #ReadOnly);
annotate service.QesDetails : QesBasicDetails.ProjectName with @(Common.FieldControl: #Mandatory);
annotate service.QesDetails : QesBasicDetails.procurementType with @(Common.FieldControl: #ReadOnly);


annotate service.QesDetails : QesBasicDetails.DeliveryState with @(
  Common.ValueList               : {
    $Type         : 'Common.ValueListType',
    CollectionPath: 'DeliveryStatesIndia',
    Parameters    : [{
      $Type            : 'Common.ValueListParameterInOut',
      LocalDataProperty: QesBasicDetails_DeliveryState,
      ValueListProperty: 'text',
    }, ],
  },
  Common.ValueListWithFixedValues: true,
  Common.FieldControl            : #Mandatory,
);


annotate service.QesDetails : QesBasicDetails.ProjectCommercial with @Common.FieldControl: #ReadOnly;
annotate service.QesDetails : QesBasicDetails.BuScmp with @Common.FieldControl: #ReadOnly;
annotate service.QesDetails : QesBasicDetails.GroupTechnical with @Common.FieldControl: #ReadOnly;
annotate service.QesDetails : QesBasicDetails.GroupCommercial with @Common.FieldControl: #ReadOnly;
annotate service.QesDetails : QesBasicDetails.PipAchived with @Common.FieldControl: #ReadOnly;


annotate service.QesDetails : QesBasicDetails.PipConsideringNcc with @(
  Common.FieldControl: #ReadOnly,
  Measures.Unit      : '%',
);

annotate service.QesApprovalDetails with {
  ApproverSelection        @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'QesApprovalDetails',
      Parameters    : [{
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: ApproverSelection,
        ValueListProperty: 'ApproverSelection',
      }, ],
    },
    Common.ValueListWithFixedValues: true
  );
  ApproverType             @Common.FieldControl: #ReadOnly;
  Remarks                  @Common.FieldControl: #ReadOnly;
  SelectedApproversDetails @Common.FieldControl: #ReadOnly;


};

annotate service.QesApprovalDetails with @(UI.LineItem #APPROVALDETAILS: [
  {
    $Type: 'UI.DataField',
    Value: ApproverType,
    Label: '{i18n>ApproverType}',
  },
  {
    $Type: 'UI.DataField',
    Value: ApproverSelection,
    Label: '{i18n>ApproverSelection}',
  },
  {
    $Type: 'UI.DataField',
    Value: Remarks,
    Label: '{i18n>Remarks1}',
  },
  {
    $Type: 'UI.DataField',
    Value: SelectedApproversDetails,
    Label: '{i18n>SelectedApproversDelegatee}',
  },
]);

annotate service.DeliveryStatesIndia with @(UI.PresentationVariant #vh_QesDetails_QesBasicDetails_DeliveryState: {
  $Type    : 'UI.PresentationVariantType',
  SortOrder: [{
    $Type     : 'Common.SortOrderType',
    Property  : text,
    Descending: false,
  }, ],
});

annotate service.QesDetails with {
  PlannedDateOfPurchaseOrderRelease @Common.FieldControl: #Mandatory
};

annotate service.QesDetails : QesBasicDetails.OprCoOrStrgCoOrPOC with @Common.FieldControl: #Mandatory;
annotate service.QesDetails : QesBasicDetails.BU with @Common.FieldControl: #Mandatory;
annotate service.QesDetails : QesBasicDetails.DeliveryLocation with @Common.FieldControl: #Mandatory;
annotate service.QesDetails : QesBasicDetails.EsnNumber with @Common.FieldControl: #Mandatory;
annotate service.QesDetails : QesBasicDetails.Commodity with @Common.FieldControl: #Mandatory;
annotate service.QesDetails : QesBasicDetails.PurchaseVolumeBasis with @Common.FieldControl: #Mandatory;
annotate service.QesDetails : QesBasicDetails.ProductSpecification with @Common.FieldControl: #Mandatory;
annotate service.QesDetails : QesBasicDetails.ProductRequired with @Common.FieldControl: #Mandatory;
annotate service.QesDetails : QesBasicDetails.ReasonForSingleSource with @Common.FieldControl: #Mandatory;
annotate service.QesDetails : QesBasicDetails.FinancialYearOfNegotiation with @Common.FieldControl: #Mandatory;
annotate service.QesDetails : QesBasicDetails.ConsideredCost with @Common.FieldControl: #Mandatory;
annotate service.QesDetails : QesBasicDetails.NccCost with @Common.FieldControl: #Mandatory;

annotate service.QesDetails with {
  ReferenceQesNo @(
    Common.ValueList               : {
      $Type         : 'Common.ValueListType',
      CollectionPath: 'QesDetails',
      Parameters    : [
        {
          $Type            : 'Common.ValueListParameterInOut',
          LocalDataProperty: ReferenceQesNo,
          ValueListProperty: 'QesNumber',
        },
        {
          $Type            : 'Common.ValueListParameterIn',
          ValueListProperty: 'QesFor',
          LocalDataProperty: QesFor,
        },
        {
          $Type            : 'Common.ValueListParameterIn',
          ValueListProperty: 'NatureOfQes',
          LocalDataProperty: NatureOfQes,
        },
        {
          $Type            : 'Common.ValueListParameterIn',
          ValueListProperty: 'NatureOfService',
          LocalDataProperty: NatureOfService,
        },
        {
          $Type            : 'Common.ValueListParameterDisplayOnly',
          ValueListProperty: 'QesBasicDetails_ProjectName',
        },
        {
          $Type            : 'Common.ValueListParameterDisplayOnly',
          ValueListProperty: 'PlannedDateOfPurchaseOrderRelease',
        },
        {
          $Type            : 'Common.ValueListParameterDisplayOnly',
          ValueListProperty: 'QesBasicDetails_ConsideredCost',
        },
        {
          $Type            : 'Common.ValueListParameterDisplayOnly',
          ValueListProperty: 'QesBasicDetails_Commodity',
        },
      ],

    },
    Common.ValueListWithFixedValues: false
  )
};
