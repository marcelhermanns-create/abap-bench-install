@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D1: project'
define root view entity ZR_BMD1_Project
  as select from ZI_BMD1_Project
  composition [0..*] of ZR_BMD1_Phase  as _Phase
  composition [0..*] of ZR_BMD1_Member as _Member
{
  key ProjectUUID,
      ProjectID,
      Title,
      Status,
      CreatedBy,
      CreatedAt,
      LastChangedAt,
      LocalLastChangedAt,
      _Phase,
      _Member
}
