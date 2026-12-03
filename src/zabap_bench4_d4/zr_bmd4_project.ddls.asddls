@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D4: project'
define root view entity ZR_BMD4_Project
  as select from ZI_BMD4_Project
  composition [0..*] of ZR_BMD4_Phase  as _Phase
  composition [0..*] of ZR_BMD4_Member as _Member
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
