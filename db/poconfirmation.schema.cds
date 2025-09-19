namespace com.siemens.siepro;

using {
  managed,
  cuid
} from '@sap/cds/common';
using from '@sap/cds-common-content';

entity PoConfirmation : cuid, managed {
  PoNumber                     : String;
  RFQ                          : String;
  Buyer                        : String;
  MaterialNumber               : String;
  PlantCode                    : String;
  CompanyCode                  : String;
  VendorCode                   : String;
  Grn                          : String;
  DeliveryDateInPo             : Date;
  ActualDeliveryDate           : Date;
  LateOrEarlyDelivery          : String;
  DeliveryStatus               : String;
  RemainderMailsCount          : String;
  ReminderDeliveryMailCount    : String;
  VendorRemark                 : String;
  EscalatedMailsCount          : String;
  AckReminderCount             : String;
  SupplierAcknowledgmentStatus : String;
  PoEscalationLevelTwo         : String;
  LineItemIdId                 : String;
  PoStatus                     : String;
  PrNumber                     : String;
  VendorEscalationManagerId    : String;
  VendorId                     : String;
  PoId                         : String;
  ConfirmationStatus           : String;
  toPoDeliConfirmationLineItem : Association to PoDeliConfirmationLineItem;
}

@cds.autoexpose
entity PoDeliConfirmationLineItem : cuid, managed {
  Indicator                       : String;
  HsnSacCode                      : String;
  PoNumber                        : String;
  MaterialCode                    : String;
  Description                     : String;
  ConfirmedDeliDate               : Date;
  QuantityOrdered                 : Decimal;
  QuantityRecived                 : Decimal;
  ConfirmedQuantity               : Decimal;
  Price                           : String;
  Uom                             : String;
  Currency                        : String;
  LineItemId                      : String;
  SupplierConfirmationReferenceNo : Decimal(10);
  Comments                        : String;
  toConfirmedPO                   : Association to PoConfirmation
}
