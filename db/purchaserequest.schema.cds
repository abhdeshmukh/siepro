namespace com.siemens.siepro;

using {
  managed,
  cuid,
  Currency
} from '@sap/cds/common';
using from '@sap/cds-common-content';
using com.siemens.siepro as admin from './schema';

@Common.SemanticKey: ['ID']
@cds.autoexpose
entity PurchaseRequestDetails : managed, cuid {
  key     ID                     : String;
          PrNumber               : String;
          PrItem                 : String;
          PrDate                 : Date;
          PurchasingOrganization : String;
          PurchasingGroup        : String;
          Recipient              : String;
          RegisteredEmail1       : String;
          RegisteredEmail2       : String;
          BillTo                 : String;
          Status                 : String;
          SecondaryBuyerId       : Integer;
          TotalCost              : Double;
          TotalEffectiveCost     : Double;
          ForwardedBy            : String;
          ForwardedByEmail       : String(254);
          EccnNumber             : String default 'N';
          Remarks                : String;
          CompanyCode            : Association to admin.CompanyCodes;
          toLineItemDetails      : Composition of many LineItemDetails
                                     on toLineItemDetails.toPurchaseRequestDetails = $self;
          toUserInfo             : Association to admin.UserInfo;
          PlantCode              : String;
          CompanyCode_code       : String;
          toplantInfo            : Association to admin.UserPlantAssignments;
          toPurchaseOrgs         : Association to admin.UserPurchaseOrgAssignments;
          Division               : String;
          ContactPerson          : String;

          toReportingManager     : Composition of many ReportingManager
                                     on toReportingManager.toPurchaseRequestDetails = $self;

          @Core.Computed: false
  virtual isSubmitted            : Boolean default false @UI.Hidden: true;

};


@cds.persistence.skip
entity ItemCategories {
  key Code : String;
}

@cds.autoexpose
entity ReportingManager : cuid {
  GID                      : String;
  Email                    : String;
  Name                     : String;
  toPurchaseRequestDetails : Association to PurchaseRequestDetails;
}


entity LineItemDetails : managed, cuid {
  WithMaterialNo              : Boolean;
  ServiceCategory             : Association to admin.ServiceMaterials;
  LineItemNumber              : String;
  ItemCategory                : String;
  MaterialCode                : String;
  ItemDesc                    : String(1500);
  ShortText                   : String;
  MatlGroup                   : String;
  Quantity                    : Integer;
  OrderingUnit                : String;
  Budget                      : Decimal(20, 2);
  Currency                    : Currency;
  DeliveryDate                : Date;
  Warranties                  : String;
  HsnSac                      : String;
  LineItemRemarks             : String;
  LineItemStatus              : String;
  AccAssignmentCategory       : String;
  AccAssignmentValue          : Association to admin.UserCostCentreMapping;
  CostCenter                  : String;
  GlAccount                   : Association to admin.UserGLAccountMapping;
  PoNumber                    : String;
  PoStatus                    : String;
  SalesOrderNo                : String;
  VendorCode                  : String;
  VendorLocation              : String;
  VendorName                  : String;
  WbsElement                  : String;
  toPurchaseRequestDetails    : Association to PurchaseRequestDetails;
  toAccAssignmentCategoryList : Composition of many AccAssignmentCategoryList;
  PoText                      : String(1500);
  ESN                         : Association to admin.EsnData;
  attachments                 : Composition of many Attachments
                                  on attachments.templateRequest = $self;
}

@cds.persistence.skip
entity ProcessingStatus {
  key Code : String;
}

entity Attachments : cuid {
  name            : String;
  contentType     : String;
  content         : LargeBinary @Core.MediaType: 'application/octet-stream';
  templateRequest : Association to LineItemDetails;
}


@cds.autoexpose
entity AccAssignmentCategoryList {
  key Code : String;
}

@cds.autoexpose
entity LineItemWisePurchaseRequest as
  select from PurchaseRequestDetails
  inner join LineItemDetails as LineItem
    on PurchaseRequestDetails.ID = LineItem.toPurchaseRequestDetails.ID
  {
    key LineItem.ID         as LineItemID,
        PurchaseRequestDetails.*,
        LineItem.WithMaterialNo,
        LineItem.ServiceCategory,
        LineItem.LineItemNumber,
        LineItem.ItemCategory,
        LineItem.MaterialCode,
        LineItem.ItemDesc,
        LineItem.ShortText,
        LineItem.MatlGroup,
        LineItem.Quantity,
        LineItem.OrderingUnit,
        LineItem.Budget,
        LineItem.Currency,
        LineItem.DeliveryDate,
        LineItem.Warranties,
        LineItem.HsnSac,
        LineItem.LineItemRemarks,
        LineItem.LineItemStatus,
        LineItem.AccAssignmentCategory,
        LineItem.AccAssignmentValue,
        LineItem.CostCenter,
        LineItem.GlAccount,
        LineItem.PoNumber,
        LineItem.PoStatus,
        LineItem.SalesOrderNo,
        LineItem.VendorCode,
        LineItem.VendorLocation,
        LineItem.VendorName,
        LineItem.WbsElement,
        LineItem.toPurchaseRequestDetails,
        LineItem.toAccAssignmentCategoryList,
        LineItem.PoText,
        LineItem.ESN,
        LineItem.attachments,
        LineItem.createdAt  as lineItemCreatedAt,
        LineItem.createdBy  as lineItemCreatedBy,
        LineItem.modifiedAt as lineItemModifiedAt,
        LineItem.modifiedBy as lineItemModifiedBy

  }
