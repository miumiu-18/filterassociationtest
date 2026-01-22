using {specialist as db} from '../../db/schema';

service joulespecialist {

  @odata.draft.enabled
  entity Customers       as projection on db.Customers;

  @readonly
  entity CustomerDetails as
    select from db.Customers as c {
          c.ID                    as customerID,
          key c.name                  as customerName,
          c.planningEntityID,
          c.iae,
          c.rbc,
          c.industry,
          c.turnover,
          c.accountExecutive.name as accountExecutiveName,
          c.bdcspecialist.name    as bdcSpecialistName,
          c.btpspecialist.name    as btpSpecialistName,
          c.bdccsm.name           as bdcCsmName,
          c.btpcsm.name           as btpCsmName,
          c.mp.name               as mpName
    };
}
