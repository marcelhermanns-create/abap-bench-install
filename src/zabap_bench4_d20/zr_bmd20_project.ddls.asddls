@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D20: project'
define root view entity ZR_BMD20_Project
  as select from ZI_BMD20_Project
  composition [0..*] of ZR_BMD20_Phase  as _Phase
  composition [0..*] of ZR_BMD20_Member as _Member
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
