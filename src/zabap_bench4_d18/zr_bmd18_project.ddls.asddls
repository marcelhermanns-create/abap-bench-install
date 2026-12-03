@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D18: project'
define root view entity ZR_BMD18_Project
  as select from ZI_BMD18_Project
  composition [0..*] of ZR_BMD18_Phase  as _Phase
  composition [0..*] of ZR_BMD18_Member as _Member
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
