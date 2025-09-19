using PoConfirmationService as service from '../../srv/poconfirmation/poconfirmation-service';

annotate service.PoConfirmation with @(

  UI.LineItem #summarypo                             : [
    {
      $Type: 'UI.DataField',
      Value: LineItemIdId,
      Label: '{i18n>Lineitem}',
    },
    {
      $Type: 'UI.DataField',
      Label: '{i18n>PoNumber}',
      Value: PoNumber,
    },
    {
      $Type: 'UI.DataField',
      Label: '{i18n>Rfq}',
      Value: RFQ,
    },
    {
      $Type: 'UI.DataField',
      Label: '{i18n>Buyer}',
      Value: Buyer,
    },
    {
      $Type: 'UI.DataField',
      Value: DeliveryDateInPo,
      Label: '{i18n>DeliveryDate}',
    },
    {
      $Type: 'UI.DataField',
      Label: '{i18n>MissingOrderConfirmation}',
      Value: RemainderMailsCount,
    },
    {
      $Type: 'UI.DataField',
      Label: '{i18n>MissingOrderConfirmationOverdue}',
      Value: AckReminderCount,
    },
    {
      $Type: 'UI.DataField',
      Label: '{i18n>DeliveryRemainder}',
      Value: ReminderDeliveryMailCount,
    },
    {
      $Type: 'UI.DataField',
      Label: '{i18n>DeliveryOverdue}',
      Value: EscalatedMailsCount,
    }
  ],

  UI.DeleteHidden                                    : true,
  UI.LineItem #confirm                               : [
    {
      $Type: 'UI.DataField',
      Value: LineItemIdId,
      Label: '{i18n>Lineitem}',
    },
    {
      $Type: 'UI.DataField',
      Label: '{i18n>PoNumber}',
      Value: PoNumber,
    },
    {
      $Type: 'UI.DataField',
      Label: 'RFQ',
      Value: RFQ,
    },
    {
      $Type: 'UI.DataField',
      Label: 'Status',
      Value: PoStatus,
    },
    {
      $Type: 'UI.DataField',
      Label: 'Buyer',
      Value: Buyer,
    },
    {
      $Type: 'UI.DataField',
      Label: 'Material Number',
      Value: MaterialNumber
    },
    {
      $Type: 'UI.DataField',
      Label: 'Description',
      Value: toPoDeliConfirmationLineItem.Description
    },
    {
      $Type: 'UI.DataField',
      Value: DeliveryDateInPo,
      Label: 'Delivery Date',
    },
    {
      $Type: 'UI.DataField',
      Value: toPoDeliConfirmationLineItem.QuantityOrdered,
      Label: '{i18n>QuantityOrdered}',
    },
    {
      $Type: 'UI.DataField',
      Value: toPoDeliConfirmationLineItem.QuantityRecived,
      Label: '{i18n>QuantityReceived}',
    },
    {
      $Type: 'UI.DataField',
      Value: toPoDeliConfirmationLineItem.Uom,
      Label: '{i18n>Uom}',
    },
    {
      $Type: 'UI.DataField',
      Value: toPoDeliConfirmationLineItem.ConfirmedQuantity,
      Label: '{i18n>SupplierConfirmedQuantity}',
    },
    {
      $Type: 'UI.DataField',
      Value: toPoDeliConfirmationLineItem.ConfirmedDeliDate,
      Label: '{i18n>SupplierConfirmedDeliveryDate}',
    },
    {
      $Type: 'UI.DataField',
      Value: toPoDeliConfirmationLineItem.SupplierConfirmationReferenceNo,
      Label: '{i18n>SupplierConfirmationReferenceNo}',
    },
    {
      $Type: 'UI.DataField',
      Value: toPoDeliConfirmationLineItem.Comments,
      Label: '{i18n>Comments}',
    },
  ],
  UI.LineItem #delivery                              : [
    {
      $Type: 'UI.DataField',
      Value: LineItemIdId,
      Label: '{i18n>Lineitem}',
    },
    {
      $Type: 'UI.DataField',
      Label: '{i18n>PoNumber}',
      Value: PoNumber,
    },
    {
      $Type: 'UI.DataField',
      Label: 'RFQ',
      Value: RFQ,
    },
    {
      $Type: 'UI.DataField',
      Label: 'Status',
      Value: PoStatus,
    },
    {
      $Type: 'UI.DataField',
      Label: 'Buyer',
      Value: Buyer,
    },
    {
      $Type: 'UI.DataField',
      Label: 'Material Number',
      Value: MaterialNumber
    },
    {
      $Type: 'UI.DataField',
      Label: 'Description',
      Value: toPoDeliConfirmationLineItem.Description
    },
    {
      $Type: 'UI.DataField',
      Value: DeliveryDateInPo,
      Label: 'Delivery Date',
    },
    {
      $Type: 'UI.DataField',
      Value: toPoDeliConfirmationLineItem.QuantityOrdered,
      Label: '{i18n>QuantityOrdered}',
    },
    {
      $Type: 'UI.DataField',
      Value: toPoDeliConfirmationLineItem.QuantityRecived,
      Label: '{i18n>QuantityReceived}',
    },
    {
      $Type: 'UI.DataField',
      Value: toPoDeliConfirmationLineItem.Uom,
      Label: '{i18n>Uom}',
    },
    {
      $Type: 'UI.DataField',
      Value: toPoDeliConfirmationLineItem.ConfirmedQuantity,
      Label: '{i18n>SupplierConfirmedQuantity}',
    },
    {
      $Type: 'UI.DataField',
      Value: toPoDeliConfirmationLineItem.ConfirmedDeliDate,
      Label: '{i18n>SupplierConfirmedDeliveryDate}',
    },
    {
      $Type: 'UI.DataField',
      Value: toPoDeliConfirmationLineItem.SupplierConfirmationReferenceNo,
      Label: '{i18n>SupplierConfirmationReferenceNo}',
    },
    {
      $Type: 'UI.DataField',
      Value: toPoDeliConfirmationLineItem.Comments,
      Label: '{i18n>Comments}',
    },
  ],


  UI.SelectionPresentationVariant #summary           : {
    $Type              : 'UI.SelectionPresentationVariantType',
    Text               : 'Summary',
    SelectionVariant   : {
      $Type        : 'UI.SelectionVariantType',
      SelectOptions: [{
        $Type       : 'UI.SelectOptionType',
        PropertyName: SupplierAcknowledgmentStatus,
        Ranges      : [{
          $Type : 'UI.SelectionRangeType',
          Sign  : #I,
          Option: #EQ,
          Low   : 'Pending',
        }, ],
      }, ],
    },
    PresentationVariant: {
      $Type         : 'UI.PresentationVariantType',
      Visualizations: ['@UI.LineItem#summarypo',
      ],
    },
  },
  UI.SelectionPresentationVariant #poconfirm         : {
    $Type              : 'UI.SelectionPresentationVariantType',
    Text               : 'PO Confirmation',
    SelectionVariant   : {
      $Type        : 'UI.SelectionVariantType',
      SelectOptions: [{
        $Type       : 'UI.SelectOptionType',
        PropertyName: SupplierAcknowledgmentStatus,
        Ranges      : [{
          $Type : 'UI.SelectionRangeType',
          Sign  : #I,
          Option: #EQ,
          Low   : 'Acknowledged',
        }, ],
      }, ],
    },
    PresentationVariant: {
      $Type         : 'UI.PresentationVariantType',
      Visualizations: ['@UI.LineItem#confirm',
      ],
    },
  },
  UI.SelectionPresentationVariant #missingorder      : {
    $Type              : 'UI.SelectionPresentationVariantType',
    Text               : 'Missing Order Confirmation and Over Due',
    SelectionVariant   : {
      $Type        : 'UI.SelectionVariantType',
      SelectOptions: [{
        $Type       : 'UI.SelectOptionType',
        PropertyName: SupplierAcknowledgmentStatus,
        Ranges      : [{
          $Type : 'UI.SelectionRangeType',
          Sign  : #I,
          Option: #EQ,
          Low   : 'Acknowledged',
        }, ],
      }, ],
    },
    PresentationVariant: {
      $Type         : 'UI.PresentationVariantType',
      Visualizations: ['@UI.LineItem#confirm',
      ],
    },
  },
  UI.SelectionPresentationVariant #delieveryremainder: {
    $Type              : 'UI.SelectionPresentationVariantType',
    Text               : 'Delivery Remainder',
    SelectionVariant   : {
      $Type        : 'UI.SelectionVariantType',
      SelectOptions: [{
        $Type       : 'UI.SelectOptionType',
        PropertyName: SupplierAcknowledgmentStatus,
        Ranges      : [{
          $Type : 'UI.SelectionRangeType',
          Sign  : #I,
          Option: #EQ,
          Low   : 'Acknowledged',
        }, ],
      }, ],
    },
    PresentationVariant: {
      $Type         : 'UI.PresentationVariantType',
      Visualizations: ['@UI.LineItem#delivery',
      ],
    },
  },

  UI.SelectionPresentationVariant #deliveryoverdue   : {
    $Type              : 'UI.SelectionPresentationVariantType',
    Text               : 'Delivery Over Due',
    SelectionVariant   : {
      $Type        : 'UI.SelectionVariantType',
      SelectOptions: [{
        $Type       : 'UI.SelectOptionType',
        PropertyName: SupplierAcknowledgmentStatus,
        Ranges      : [{
          $Type : 'UI.SelectionRangeType',
          Sign  : #I,
          Option: #EQ,
          Low   : 'Acknowledged',
        }, ],
      }, ],
    },
    PresentationVariant: {
      $Type         : 'UI.PresentationVariantType',
      Visualizations: ['@UI.LineItem#delivery',
      ],
    },
  },

);
