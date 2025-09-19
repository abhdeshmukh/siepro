namespace com.siemens.siepro;

using {
  managed,
  cuid,
  Currency,
  Language,
  Country
} from '@sap/cds/common';
using from '@sap/cds-common-content';
using com.siemens.siepro as admin from './schema';

@Common.SemanticKey: ['RequestForQuotation']
entity RequestForQuotation : cuid, managed {
  RequestForQuotation                     : String(36);
  Activation_ac                           : Boolean;
  ApproverName                            : String(40);
  ApproverUser                            : String(12);
  BindingPeriodValidityEndDate            : Date;
  Cancel_ac                               : Boolean;
  CashDiscount1Days                       : Decimal(3) default 0;
  CashDiscount1Percent                    : Decimal(5, 3) default 0;
  CashDiscount2Days                       : Decimal(3) default 0;
  CashDiscount2Percent                    : Decimal(5, 3) default 0;
  CompanyCode                             : Association to admin.CompanyCodes;
  Complete_ac                             : Boolean;
  Copy_rfq_ac                             : Boolean;
  CorrespncInternalReference              : String(12);
  Delete_mc                               : Boolean;
  DisplayErrorLog_ac                      : Boolean;
  DocumentCurrency                        : Currency;
  Edit_ac                                 : Boolean;
  FollowOnDocumentCategory                : String(1);
  FollowOnDocumentType                    : String(4);
  FullName                                : String(80);
  Get_bidder_proposals_ac                 : Boolean;
  IncotermsClassification                 : String(3);
  IncotermsClassification_Text            : String(30);
  IncotermsLocation1                      : String(70);
  IncotermsLocation2                      : String(70);
  IncotermsTransferLocation               : String(28);
  IncotermsVersion                        : String(4);
  IncotermsVersion_Text                   : String(30);
  Language_key                            : Language;
  LatestRegistrationDate                  : Date;
  NetPaymentDays                          : Decimal(3);
  NoteTypeListText                        : String(450);
  PaymentTerms                            : Association to admin.PaymentTerms;
  PaymentTerms_Text                       : String(30);
  Preparation_ac                          : Boolean;
  PurchasingDocumentCategory              : String;
  PurchasingDocumentType                  : String(4);
  PurchasingDocumentType_Text             : String(20);
  PurchasingGroup                         : String(3);
  PurchasingItemHasHierarchy              : Boolean;
  PurchasingOrganization                  : String(4);
  PurContrValidityEndDate                 : Date;
  PurContrValidityStartDate               : Date;
  QuotationDeadline                       : Date;
  ApplyBy                                 : Date;
  RequestForQuotation_Text                : String(20);
  RequestForQuotationName                 : String(40);
  RFQAwardingType                         : String(1);
  RFQExternalProcessingType               : String(4);
  RFQLifecycleStatus                      : String;
  RFQPublishingDate                       : Date;
  ScenarioIsRelevantForHierarchy          : String;
  SetRFQForQteAutomnToCompleted_ac        : Boolean;
  SrvcProcmtItmHierIsEnbld                : Boolean;
  Submit_for_approval_ac                  : Boolean;
  TargetAmount                            : Decimal(16, 3);
  Update_mc                               : Boolean;
  Validation_ac                           : Boolean;
  Withdraw_from_approval_ac               : Boolean;
  toUserDetails                           : Association to admin.UserInfo;
  toCompanyCodeValueHelp                  : Association to admin.CompanyCodes;
  toPaymentTermsValueHelp                 : Association to admin.PaymentTerms;
  toPurchasingGroupValueHelp              : Association to admin.PurchaseOrganizations;
  toPurchasingOrgValueHelp                : Association to admin.PurchaseGroups;
  toValidatePriceWithInfoRecordsValueHelp : Association to ValidatePriceWithInfoRecords;
  toRFQItem                               : Composition of many RFQItem
                                              on toRFQItem.toRFQ = $self;

  toOutputDetails                         : Composition of many OutputDetails
                                              on toOutputDetails.OutputID = $self.ID;

  toattachments                           : Composition of many Attachmentsrfq
                                              on toattachments.totemplateRequest = $self;

  toNotes                                 : Composition of many Notes
                                              on toNotes.toNote = $self;

  toBidders                               : Composition of many Bidders
                                              on toBidders.toBidder = $self;

  toSupplierQuotation                     : Association to many SupplierQuotation
                                              on toSupplierQuotation.ID = $self.ID;


}

@cds.autoexpose
entity Notes : cuid {
  Languagekey : String(40);
  Text        : String(100);
  toNote      : Association to RequestForQuotation;
}

@cds.autoexpose
entity QuotationNotes : cuid {
  Languagekey : String(50);
  Text        : String(100);
  toNote      : Association to SupplierQuotation;
}

entity ItemNotes : cuid {
  Languagekey : String(50);
  Text        : String(100);
  toNote      : Association to RFQItem;
}


entity Suppliers : cuid {
  Supplier             : String(50);
  Address              : String(100);
  Country              : String(50);
  Email                : String(100);
  name                 : String(100);
  PurchaseOrganization : String(4);
  PhoneNumber          : String(20);
  MobileNumber         : String(20);
  Countrycode          : String(3);

}


entity QuotationType : cuid {
  QuotationType : String(50)
}

entity QtnLifecycleStatus : cuid {
  QtnLifecycleStatus : String(50)
}

@cds.autoexpose
entity Bidders : cuid {
  Supplier             : String(50);
  Address              : String(100);
  Country              : String(50);
  Email                : String(100);
  name                 : String(100);
  PurchaseOrganization : String(4);
  PhoneNumber          : String(20);
  MobileNumber         : String(20);
  RFQItem              : String;
  toSupplier           : Association to Suppliers
                           on toSupplier.Supplier = $self.Supplier;
  toBidder             : Association to RequestForQuotation;
  toRFQItem            : Composition of many RFQItem
                           on toRFQItem.ID = $self.RFQItem;
  BidderResponseStatus : String;

}


entity Attachmentsrfq : cuid {
  Name              : String;
  ContentType       : String;
  Content           : LargeBinary @Core.MediaType: 'application/octet-stream';
  totemplateRequest : Association to RequestForQuotation;
}


@cds.autoexpose
entity RFQItem : cuid {
  AddressID                      : String(10);
  PhoneNumber                    : Integer;
  EmailID                        : String(100);
  Country                        : Country;
  City                           : String;
  BaseUnit                       : String(3);
  FormattedPurRequisitionItem    : String(30);
  IncotermsTransferLocation      : String(28);
  IsInfoRecordUpdated            : Boolean;
  IsOutline                      : Boolean;
  IsStatisticalItem              : Boolean;
  ItemDeliveryAddressID          : String(10);
  ManualDeliveryAddressID        : String(10);
  Manufacturer                   : String(10);
  ManufacturerMaterial           : String(40);
  ManufacturerMaterial_Text      : String(40);
  ManufacturerPartNmbr           : String(40);
  Material                       : String(40);
  MaterialGroup                  : String(9);
  MaterialGroup_Text             : String(20);
  NoteTypeListText               : String(450);
  OrderItemQtyToBaseQtyDnmntr    : Decimal(5);
  OrderItemQtyToBaseQtyNmrtr     : Decimal(5);
  OrderQuantityUnit              : String(3);
  PerformancePeriodEndDate       : DateTime;
  PerformancePeriodStartDate     : DateTime;
  Plant                          : String(4);
  PlantName                      : String(30);
  Preparation_ac                 : Boolean;
  ProductType                    : String;
  PurchaseRequisition            : String(10);
  PurchaseRequisitionItem        : String(5);
  PurchasingDocumentCategory     : String;
  PurchasingDocumentItemText     : String(40);
  PurchasingInfoRecordUpdateCode : String(1);
  PurchasingParentItem           : String(5);
  PurgExternalSortNumber         : String(5);
  ReferenceDeliveryAddressID     : String(10);
  RequestForQuotation            : String(36);
  RequestForQuotationItem        : String(5);
  RFQExternalProcessingType      : String(4);
  ScheduleLineDeliveryDate       : DateTime;
  ScheduleLineOrderQuantity      : Decimal(13, 3);
  Validation_ac                  : Boolean;
  toRFQ                          : Association to RequestForQuotation;
  toItemNotes                    : Composition of many ItemNotes
                                     on toItemNotes.toNote = $self;
}

@cds.autoexpose
@cds.odata.valuelist
entity ValidatePriceWithInfoRecords : cuid, managed {
  InfoRecordId                         : String;
  InfoRecord                           : String;
  VendorMaterialNumber                 : String;
  CountryOfOrigin                      : String;
  AvailableDeliverableFrom             : Date;
  AvailableDeliverableUntil            : Date;
  VendorAccountNumber                  : String;
  MaterialNumber                       : String;
  PlannedDeliveryTime                  : String;
  StandardPurchaseOrderQuantity        : Integer;
  MinimumPurchaseOrderQuantity         : Integer;
  NetPriceInPurchasingInfoRecord       : Double;
  PriceValidUntil                      : Date;
  PriceDeterminationPricingDateControl : String;
  QuotationNumber                      : String;
  QuotationValidityDate                : Date;
  OrderPriceUnit                       : String;
  CurrencyKey                          : String;
  Plant                                : String;
  PurchasingOrganization               : String;
  PurchasingInfoRecordCategory         : String;
  InfoRecordText                       : String;
  ValidityStartDate                    : Date;
  ValidityEndDate                      : Date;
  ConditionType                        : String;
  MaterialIdId                         : Integer;
}


@cds.autoexpose
entity SupplierQuotation : cuid, managed {
  DocumentCurrency           : Currency;
  AddressID                  : String(10);
  Country                    : String(10);
  FullName                   : String(80);
  CashDiscount1Days          : Decimal(3) default 0;
  CashDiscount1Percent       : Decimal(5, 3) default 0;
  CashDiscount2Days          : Decimal(3) default 0;
  CashDiscount2Percent       : Decimal(5, 3) default 0;
  NetPaymentDays             : Decimal(3);
  PaymentTerms               : Association to admin.PaymentTerms;
  IsEndOfPurposeBlocked      : Boolean;
  PurchasingDocumentCategory : String(1);
  PurchasingDocumentType     : String(4);
  PurchasingGroup            : String(3);
  PurchasingOrganization     : String(4);
  QtnLifecycleStatus         : String(2);
  QtnLifecycleStatus_Text    : String(60);
  QuotationSubmissionDate    : Date;
  createdOn                  : DateTime;
  RequestForQuotation        : String(10);
  RequestForQuotation_Text   : String;
  RFQType                    : String;
  QuotationType              : String;
  Supplier                   : String(10);
  SupplierName               : String(35);
  SupplierQuotation          : String(10);
  SupplierQuotation_Text     : String(500);
  TotalNetAmount             : Decimal(14, 3);
  RFQItem                    : String;
  toSupplierQuotation        : Association to RequestForQuotation;
  toQuotationItem            : Composition of many QuotationItem
                                 on toQuotationItem.toSupplierQuotation.ID = $self.ID;
  toQuotationNotes           : Composition of many QuotationNotes
                                 on toQuotationNotes.toNote = $self;
  toNegotiations             : Association to many NegotiationItem
                                 on toNegotiations.ID = $self.ID;
}

@cds.autoexpose
entity QuotationItem : cuid, managed {
  AddressID                      : String;
  NetPriceInPurchasingInfoRecord : Double;
  QuotationQuantity              : Decimal(14, 3);
  AwardedQuantity                : String;
  ScheduleLineDeliveryDate       : DateTime;
  ScheduleLineOrderQuantity      : Decimal(13, 3);
  toSupplierQuotation            : Association to SupplierQuotation;
  toRFQItem                      : Association to RFQItem;

}


@cds.autoexpose
entity OutputDetails : managed {
  key OutputID        : String(10);
      Log             : String(10);
      Stratus         : String(1);
      DispatchTime    : DateTime;
      OutputType      : String(1);
      Role            : String(1);
      Recipient       : String(1);
      Channel         : String(1);
      FormLanguage    : String(1);
      FormTemplate    : String(1);
      ChangedOn       : DateTime;
      FromCountry     : String(3);
      Attachment      : String(10);
      Display         : String(1);
      Details         : String(1);
      ChangeIndicator : String(1);
      RefrenceItemId  : String(10);
      SenderCountry   : String(3);
      UntagPDF        : String(1);
}

@cds.autoexpose
entity NegotiationItem : cuid, managed {
  key ID                     : String;
      LineItemNumber         : String;
      RequestForQuotation    : String;
      FinalPrice             : Double;
      OriginalPrice          : Double;
      TotalPrice             : Double;
      BuyerCounterOffer      : Double;
      BuyerRemarks           : String;
      SupplierRemarks        : String;
      NegotiationCount       : Integer;
      NegotiationStatus      : String;
      OfferAcceptanceStatus  : String;
      OriginalPaymentTerms   : String;
      FinalPaymentTerms      : String;
      PackingPercentOrAmount : String;
      OriginalPackingCharge  : Double;
      FinalPackingCharge     : Double;
      FreightPercentOrAmount : String;
      OriginalFreightCharge  : Double;
      FinalFreightCharge     : Double;
      BuyerIdId              : Integer;
      PrIdId                 : Integer;
      RfqTemplateIdId        : Integer;
      SupplierIdId           : Integer;
      UnRegVendorId          : Integer;
      toSupplierQuotation    : Association to SupplierQuotation;
      toRequestForQuotation  : Association to RequestForQuotation;


}


entity Material {
  key Name : String;
}

entity LocationName {
  key Name : String(100);
}
