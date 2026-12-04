@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D32: project'
define root view entity ZR_BMD32_Project
  as select from ZI_BMD32_Project
  composition [0..*] of ZR_BMD32_Phase  as _Phase
  composition [0..*] of ZR_BMD32_Member as _Member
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
