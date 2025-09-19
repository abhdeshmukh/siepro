using com.siemens.siepro as rfq from '../../db/rfq.shema';
using from '@sap/cds-common-content';

service RfqService {


  @Common.DraftRoot.ActivationAction: 'RfqService.RfqCopy'
  @odata.draft.enabled
  entity RfqRequest                   as projection on rfq.RequestForQuotation
    actions {
      action RfqCopy(in : $self) returns RfqRequest;
    }

  entity OutputDetails                as projection on rfq.OutputDetails;

  type inText : {
    comment : String;
  };

  @UI.CreateHidden   : true
  @Common.SideEffects: {TargetEntities: ['/RfqService.EntityContainer/Notes']}
  entity Notes                        as projection on rfq.Notes;

  @UI.CreateHidden   : true
  @Common.SideEffects: {TargetEntities: ['/RfqService.EntityContainer/QuotationNotes']}
  entity QuotationNotes               as projection on rfq.QuotationNotes;

  @UI.CreateHidden: true
  entity ItemNotes                    as projection on rfq.ItemNotes;

  action addNote(
                 @Common.Label: 'Language'
                 @Common: {
                   Text           : language.name,
                   TextArrangement: #TextOnly
                 }
                 @Common.ValueListWithFixedValues: true
                 @Common.ValueList: {
                   $Type         : 'Common.ValueListType',
                   Label         : '{i18n>Languages}',
                   CollectionPath: 'Languages',
                   Parameters    : [
                     {
                       $Type            : 'Common.ValueListParameterInOut',
                       LocalDataProperty: LanguageKey,
                       ValueListProperty: 'code'
                     },
                     {
                       $Type            : 'Common.ValueListParameterDisplayOnly',
                       ValueListProperty: 'name'
                     }
                   ]
                 }
                 @mandatory
                 @UI.Placeholder: '{i18n>SelectLanguage}'
                 LanguageKey : String,

                 text : inText : comment);

  entity Suppliers                    as projection on rfq.Suppliers;
  entity QuotationType                as projection on rfq.QuotationType;
  entity QtnLifecycleStatus           as projection on rfq.QtnLifecycleStatus;

  entity Bidders                      as projection on rfq.Bidders
    actions {
      @(
        cds.odata.bindingparameter.name: '_it',
        Common.SideEffects             : {TargetProperties: ['_it/BidderResponseStatus']}
      )
      action DeclineRFQ();
    };


  @odata.draft.enabled
  @UI.CreateHidden: true
  entity SupplierQuotation            as projection on rfq.SupplierQuotation;


  action createSupplierQuotation(RequestForQuotation_ID : String, SupplierID : String) returns {
    ID : String
  };

  action createRFQ(prNumber : String, lineItemID : String)                             returns {
    ID : String
  };


  @UI.CreateHidden: true
  entity QuotationItem                as projection on rfq.QuotationItem;

  entity RFQItem                      as projection on rfq.RFQItem;
  entity Material                     as projection on rfq.Material;
  entity LocationName                 as projection on rfq.LocationName;

  @UI.CreateHidden: true
  entity ValidatePriceWithInfoRecords as projection on rfq.ValidatePriceWithInfoRecords;

  action sendNegotiation(negotiationItemId : UUID,
                         finalPrice : Double,
                         buyerCounterOffer : Double,
                         buyerRemarks : String,
                         finalPaymentTerms : String,
                         finalPackingCharge : Double,
                         finalFreightCharge : Double,
                         negotiationStatus : String)                                   returns String;


  action SupplierMarketAssessment(toValidatePriceWithInfoRecords : array of String  @(Common: {

  ValueList: {
    CollectionPath: 'ValidatePriceWithInfoRecords',
    Label         : 'i18n>Suppliers',
    Parameters    : [
      {
        $Type            : 'Common.ValueListParameterInOut',
        ValueListProperty: 'ID',
        LocalDataProperty: toValidatePriceWithInfoRecords
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'InfoRecord'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'VendorMaterialNumber'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'CountryOfOrigin'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'AvailableDeliverableFrom'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'AvailableDeliverableUntil'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'VendorAccountNumber'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'MaterialNumber'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'PlannedDeliveryTime'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'StandardPurchaseOrderQuantity'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'MinimumPurchaseOrderQuantity'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'NetPriceInPurchasingInfoRecord'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'PriceValidUntil'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'PriceDeterminationPricingDateControl'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'QuotationNumber'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'QuotationValidityDate'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'OrderPriceUnit'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'CurrencyKey'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'Plant'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'PurchasingOrganization'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'PurchasingInfoRecordCategory'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'InfoRecordText'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'ValidityStartDate'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'ValidityEndDate'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'ConditionType'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'MaterialIdId'
      }
    ]
  }})  @mandatory  @UI.Placeholder: '{i18n>SelectSupplier}',  )
}

annotate RfqService.inText : comment with @UI.MultiLineText: true;
annotate RfqService.inText : comment with @Common.Label: ' Enter Text';
