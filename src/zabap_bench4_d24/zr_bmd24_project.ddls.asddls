@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D24: project'
define root view entity ZR_BMD24_Project
  as select from ZI_BMD24_Project
  composition [0..*] of ZR_BMD24_Phase  as _Phase
  composition [0..*] of ZR_BMD24_Member as _Member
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
