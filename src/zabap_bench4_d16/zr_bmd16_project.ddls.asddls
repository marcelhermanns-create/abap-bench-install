@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D16: project'
define root view entity ZR_BMD16_Project
  as select from ZI_BMD16_Project
  composition [0..*] of ZR_BMD16_Phase  as _Phase
  composition [0..*] of ZR_BMD16_Member as _Member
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
