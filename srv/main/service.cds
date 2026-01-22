using { specialist as db } from '../../db/schema';

service appspecialist {
  
  @odata.draft.enabled
  entity Customers as projection on db.Customers;
  entity BTPSpecialists as projection on db.BTPSpecialists;
  entity BDCSpecialists as projection on db.BDCSpecialists;
  entity AccountsExecutive as projection on db.AccountsExecutive;
  entity BTPCsmanagers as projection on db.BTPCsmanagers;
  entity BDCCsmanagers as projection on db.BDCCsmanagers;
  entity Mps as projection on db.Mps;
}
