@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D15: project'
define root view entity ZR_BMD15_Project
  as select from ZI_BMD15_Project
  composition [0..*] of ZR_BMD15_Phase  as _Phase
  composition [0..*] of ZR_BMD15_Member as _Member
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
