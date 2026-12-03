@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D22: project'
define root view entity ZR_BMD22_Project
  as select from ZI_BMD22_Project
  composition [0..*] of ZR_BMD22_Phase  as _Phase
  composition [0..*] of ZR_BMD22_Member as _Member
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
