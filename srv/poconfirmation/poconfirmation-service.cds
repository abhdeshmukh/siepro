using com.siemens.siepro as procurement from '../../db/poconfirmation.schema';

@requires: [
  'authenticated-user',
  'ADMIN'
]
service PoConfirmationService {
  entity PoConfirmation              as projection on procurement.PoConfirmation;
  entity PoDeliConfirmationLineItems as projection on procurement.PoDeliConfirmationLineItem;
  action sendEmail(from : String, to : String, subject : String, text : String, description : String, quantity : String, vendor : String, deliveryDate : Date, poItemNumber : Int16, category : String) returns String;
}
