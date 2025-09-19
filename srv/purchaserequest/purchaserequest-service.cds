using com.siemens.siepro as purchaserequest from '../../db/purchaserequest.schema';

@requires: ['authenticated-user']
service PurchaseRequestService {
      @odata.draft.enabled
      @Common.DraftRoot.ActivationAction: 'PurchaseRequestService.ProductCopy'

      @(restrict: [
    {
      grant: ['*'],
      to   : [
        'Requestor',
        'ADMIN'
      ]
    },
    {
      grant: 'READ',
      to   : ['Reporting Manager']
    }
  ])
  entity PurchaseRequestDetails      as projection on purchaserequest.PurchaseRequestDetails
    actions {
      action ProductCopy(in : $self) returns PurchaseRequestDetails;
      @Core.OperationAvailable: {$value: in.isSubmitted}
      action delegatePurchaseRequest(Email : String(100)  @Common: {Label: 'Email'}  @mandatory  );
    }

  entity ItemCategories              as projection on purchaserequest.ItemCategories;
  entity ReportingManager            as projection on purchaserequest.ReportingManager;

  entity LineItemDetails             as
    projection on purchaserequest.LineItemDetails {
      *,
      AccAssignmentValue as AccAssignmentValue_Dropdown,
      AccAssignmentValue as AccAssignmentValue_Text
    };


  // this singleton entity will be used to determine which elements are hidden (for now it's the actions relevant only for the requestor)
  @odata.singleton  @cds.persistency.skip
  entity Configuration {
    key ID        : String;
        isManager : Boolean
  }

  entity Attachments                 as projection on purchaserequest.Attachments;

  @UI.DeleteHidden: true
  entity LineItemWisePurchaseRequest as projection on purchaserequest.LineItemWisePurchaseRequest;
}
