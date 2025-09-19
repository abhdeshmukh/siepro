namespace com.siemens.siepro;

using {
  managed,
  cuid,
  Currency,
  sap
} from '@sap/cds/common';


entity QesDetails : managed, cuid {
          QesNumber                         : String;
          WorkflowName                      : String(50);
          QesStatus                         : String;
          QesFor                            : String;
          QesType                           : String;
          PlannedDateOfPurchaseOrderRelease : Date;
          NatureOfQes                       : String;
          NatureOfService                   : String;
          ApplicableQESFormTemplate         : String;
          QesBasicDetails                   : QesBasicDetails;
          SupplierApprovedBySiemensCustomer : String;
          VendorPriceLevel                  : String;
          VendorRecommended                 : String;
          toQesVendorDetails                : Composition of many QesVendorDetails
                                                on toQesVendorDetails.toQesDetails = $self;
          toWbsElements                     : Composition of many WbsElements
                                                on toWbsElements.toQesDetails = $self; //need to add more pending information after disucssion
          toNegotationDetails               : Composition of many NegotiationDetails
                                                on toNegotationDetails.toQesDetails = $self;
          toCommodityDetails                : Composition of many CommodityDetails
                                                on toCommodityDetails.toQesDetails = $self;
          toQesApprovalDetails              : Composition of many QesApprovalDetails
                                                on toQesApprovalDetails.toQesDetails = $self;
          CostCollectorType                 : String;
          OrderNo                           : String;

          // being used for the copy and update options on QesType
          @Core.Computed: false
  virtual ReferenceQesNo                    : UUID default null;

}

@cds.persistence.skip
entity QesStatus {
  key Code : String;
}

@cds.persistence.skip
entity NatureOfService {
  key Code : String;
}

@cds.persistence.skip
entity SupplierApprovedTypes {
  key Code : String;
}

@cds.persistence.skip
entity VendorrecommTypes {
  key Code : String;
}

@cds.persistence.skip
entity VendorpricelevelTypes {
  key Code : String;
}

@cds.persistence.skip
entity QesForTypes {
  key Code : String;
}

@cds.persistence.skip
entity QesTypes {
  key Code : String;
}

@cds.persistence.skip
entity ApplicableQESFormTemplates {
  key Code : String;
}

@cds.persistence.skip
entity NatureOfQesTypes {
  key Code : String;
}

@cds.persistence.skip
entity CostCollectorTypes {
  key Code : String;
}

@cds.persistence.skip
entity OrderNumbers {
  key Code : String;
}

@cds.persistence.skip
entity SystemEarthing {
  key Code : String;
}

@cds.persistence.skip
entity VoltageGrade {
  key Code : String;
}

@cds.persistence.skip
entity ConductorMaterial {
  key Code : String;
}

@cds.persistence.skip
entity Insulation {
  key Code : String;
}

@cds.persistence.skip
entity Armoured {
  key Code : String;
}

@cds.persistence.skip
entity Armouring {
  key Code : String;
}

@cds.persistence.skip
entity InnerSheath {
  key Code : String;
}

@cds.persistence.skip
entity OuterSheath {
  key Code : String;
}

@cds.persistence.skip
entity Screening {
  key Code : String;
}

@cds.persistence.skip
entity MaterialAndSizeOfScreening {
  key Code : String;
}

type QesBasicDetails {
  ProjectName                : String(20);
  ProjectId                  : String(10);
  procurementType            : String(10);
  OprCoOrStrgCoOrPOC         : String;
  BU                         : String;
  SlIndiaLocation            : String;
  DeliveryLocation           : String(50);
  DeliveryState              : String;
  Commodity                  : String;
  ReasonForSingleSource      : String;
  PurchaseVolumeBasis        : String;
  EsnNumber                  : String(20);
  OtherEsnNumber             : String(1000);
  ProductRequired            : String(20);
  ProductSpecification       : String(1000);
  ProjectCommercial          : String;
  BuScmp                     : String;
  GroupTechnical             : String;
  GroupCommercial            : String;
  isStockPurchase            : Boolean;
  WBSElement                 : String;
  InvestmentOrder            : String;
  ConsideredCost             : Decimal(38, 2);
  PipAchived                 : Decimal(38, 2);
  NccCost                    : Decimal(38, 2);
  NetOfSaving                : Decimal(38, 2);
  FinancialYearOfNegotiation : String;
  PipConsideringNcc          : Decimal(38, 2);
  Comments                   : String
}

entity DeliveryStatesIndia : sap.common.CodeList {
  key code : String(10);
      text : String(100);
}

@assert.unique: {UniqueVendorCode: [VendorCode]}
entity QesVendorDetails : cuid {
  VendorCode                               : String(8);
  IsNewVendor                              : Boolean;
  SupplierName                             : String;
  VendorCity                               : String;
  VendorCountry                            : String;
  VendorContactPerson                      : String(50);
  VendorContactNo                          : String(20);
  OriginalCurrency                         : Currency;
  ConversionFactor                         : String(50);
  GoodsOriginState                         : String;
  TechnialSpecificationComplled            : String;
  FinalQuotationReference                  : String;
  QuotationDate                            : DateTime;
  Penalty                                  : String;
  LiquidatedDamages                        : String;
  Warranty                                 : String(100);
  ContractPerfomance                       : String;
  VendorTermsOfPayment                     : String;
  VendorQTermsOfPayment                    : String;
  FinalTermsOfPayment                      : String;
  RemarksForCommercialTerms                : String;
  AdvancePercentage                        : String;
  Advance                                  : String;
  OriginalQPriceMaterial                   : Decimal(38, 2);
  OriginalQPriceServices                   : Decimal(38, 2);
  OtherCost                                : String;
  OriginalQPriceTotal                      : Decimal(38, 2);
  ReductionAchievedWithRefToQuotPrice      : Decimal(38, 2);
  ReductionAchievedWithRefToQuotPriceTotal : Decimal(38, 2);
  DiscountedOrNegotiatedPriceMaterial      : String;
  DiscountedOrNegotiatedPriceService       : String;
  DiscountedOrNegotiatedPriceServiceTotal  : Decimal(38, 2);
  toVendorOtherDetails                     : Association to VendorOtherDetails;
  toVendorAdditionalDetails                : Association to VendorAdditionalDetails;
  toQesDetails                             : Association to QesDetails;
}

@cds.autoexpose
entity VendorAdditionalDetails : cuid {
  InternationalFrieght            : Decimal(38, 2);
  CustomsDuty                     : Decimal(38, 2);
  CustomsClearenceCharge          : Decimal(38, 2);
  Packing                         : Decimal(38, 2);
  GoodsAndServiceChargesMaterials : Decimal; // in percentage
  GoodsAndServiceChargesServices  : Decimal; // in percentage
  AnyOtherLevy                    : Decimal;
  DomesticFriegt                  : Decimal;
  TotalPrice                      : Decimal(38, 2);
  OtherCostRemark                 : String;
  Transitinsurance                : String;
  OtherCostAmount                 : Decimal;
  TotalPricePostLoading           : Decimal(38, 2);
  ExcludedAmount                  : Decimal(38, 2);
  EvaluvationTotalPrice           : Decimal(38, 2);
  toQesVendorDetails              : Association to QesVendorDetails;
}

@cds.autoexpose
entity VendorOtherDetails : cuid {
  ReductionAchieved                 : Decimal(38, 2);
  PriceFirm                         : String;
  RemarkForCost                     : String;
  SupplierApprovedBySiemensCustomer : String @assert.range enum {
    Yes;
    No;
    NA;
  };
  VendorPriceLevel                  : String @assert.range enum {
    L1;
    L2;
    L3;
    L4;
  };
  VendorRecommended                 : String @assert.range enum {
    Yes;
    No;
    NA;
  };
  SplitOrderValue                   : String;
  RemarkForVendorRecommendation     : String;
  PoNumber                          : String;
  Commentss                         : String;
  toQesVendorDetails                : Association to QesVendorDetails;
}

entity WbsElements : managed, cuid {
  WbsElement               : String;
  AmountInOEC              : String;
  AmountConsumed           : String;
  ManualAdjustment         : String;
  ConsideredCost           : String;
  CumulativeConsideredCost : Decimal(38, 2);
  toQesDetails             : Association to QesDetails;
}


entity NegotiationDetails : managed, cuid {
  vendorNumber        : String(8);
  Stage               : Integer;
  RevisedPrice        : Decimal(38, 2);
  Basis               : String(250);
  DateOfNegotiation   : DateTime;
  SiemensParticipants : String(250);
  VendorParticipants  : String(250);
  NegotiationThrough  : String(250);
  Remarks             : String(500);
  toQesDetails        : Association to QesDetails;
}


entity CommodityDetails : managed, cuid {
  SetNo                      : String;
  NoOfCores                  : Integer;
  CableSize                  : String;
  SystemEarthing             : String;
  VoltageGrade               : String;
  ConductorMaterial          : String;
  Insulation                 : String;
  Armoured                   : String;
  Armouring                  : String;
  InnerSheath                : String;
  OuterSheath                : String;
  Screening                  : String;
  MaterialAndSizeOfScreening : String;
  AdditionInfo               : String;
  Length                     : String;
  UnitPrice                  : Decimal(38, 2);
  toQesDetails               : Association to QesDetails;
}


entity QesApprovalDetails : managed, cuid {
  ApproverType             : String;
  ApproverSelection        : String;
  Remarks                  : String;
  SelectedApproversDetails : String;
  toQesDetails             : Association to QesDetails;
}
