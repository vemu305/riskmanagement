using { riskmanagement.Risk, riskmanagement.Mitigation } from '../db/schema';

service RiskService {

  entity Risks as projection on Risk {
    *,
    mitigation
  };

  entity Mitigations as projection on Mitigation;

}