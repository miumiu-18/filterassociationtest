namespace specialist;

using {
    cuid,
    managed
} from '@sap/cds/common';

entity Customers : cuid, managed {
  planningEntityID : String(36);
  name : String(100);
  iae : String(255);
  rbc : String(255);
  industry : String(255);
  turnover : Decimal(15,2);
  accountExecutive : Association to AccountsExecutive;
  bdcspecialist : Association to BDCSpecialists;
  btpspecialist : Association to BTPSpecialists;
  bdccsm : Association to BDCCsmanagers;
  btpcsm : Association to BTPCsmanagers;
  mp: Association to Mps;
}
entity BTPCsmanagers : cuid {
  name : String(100);
}

entity BDCCsmanagers : cuid {
  name : String(100);
}

entity BTPSpecialists : cuid {
  name : String(100);
}

entity BDCSpecialists : cuid {
  name : String(100);
}

entity Mps : cuid {
  name : String(100);
}

entity AccountsExecutive : cuid {
  name : String(100);
}