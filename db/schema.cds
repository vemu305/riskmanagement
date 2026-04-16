namespace riskmanagement;

entity Risk {
  key ID        : UUID;
      createdAt : Date;
      createdBy : String;
      title     : String;
      owner     : String;
      prio_code : String(1);
      descr     : String;
      miti_ID   : UUID;
      impact    : Integer;
      criticality : Integer;
      

  // Association
mitigation : Composition of many Mitigation
  on mitigation.ID = miti_ID;
}

entity Mitigation {
  key ID        : UUID;
      createdAt : Date;
      createdBy : String;
      descr     : String;
      owner     : String;
      timeline  : String;
}