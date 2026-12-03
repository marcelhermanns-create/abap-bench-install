@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D19: project'
define root view entity ZR_BMD19_Project
  as select from ZI_BMD19_Project
  composition [0..*] of ZR_BMD19_Phase  as _Phase
  composition [0..*] of ZR_BMD19_Member as _Member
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
