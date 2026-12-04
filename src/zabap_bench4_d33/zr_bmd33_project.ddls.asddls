@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D33: project'
define root view entity ZR_BMD33_Project
  as select from ZI_BMD33_Project
  composition [0..*] of ZR_BMD33_Phase  as _Phase
  composition [0..*] of ZR_BMD33_Member as _Member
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
