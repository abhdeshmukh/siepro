using com.siemens.siepro as procurement from '../../db/qes.schema';

@requires: ['authenticated-user']
service QesService {
  @odata.draft.enabled
  entity QesDetails                 as projection on procurement.QesDetails;

  entity QesForTypes                as projection on procurement.QesForTypes;
  entity QesTypes                   as projection on procurement.QesTypes;
  entity ApplicableQESFormTemplates as projection on procurement.ApplicableQESFormTemplates;
  entity NatureOfQesTypes           as projection on procurement.NatureOfQesTypes;
  entity NatureOfService            as projection on procurement.NatureOfService;
  entity CostCollectorTypes         as projection on procurement.CostCollectorTypes;
  entity OrderNumbers               as projection on procurement.OrderNumbers;
  entity SystemEarthing             as projection on procurement.SystemEarthing;
  entity VoltageGrade               as projection on procurement.VoltageGrade;
  entity ConductorMaterial          as projection on procurement.ConductorMaterial;
  entity Insulation                 as projection on procurement.Insulation;
  entity Armoured                   as projection on procurement.Armoured;
  entity Armouring                  as projection on procurement.Armouring;
  entity InnerSheath                as projection on procurement.InnerSheath;
  entity OuterSheath                as projection on procurement.OuterSheath;
  entity Screening                  as projection on procurement.Screening;
  entity MaterialAndSizeOfScreening as projection on procurement.MaterialAndSizeOfScreening;
  entity SupplierApprovedTypes      as projection on procurement.SupplierApprovedTypes;
  entity VendorrecommTypes          as projection on procurement.VendorrecommTypes;
  entity VendorpricelevelTypes      as projection on procurement.VendorpricelevelTypes;
  entity DeliveryStatesIndia        as projection on procurement.DeliveryStatesIndia;
}
