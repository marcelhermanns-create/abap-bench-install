@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D36: project'
define root view entity ZR_BMD36_Project
  as select from ZI_BMD36_Project
  composition [0..*] of ZR_BMD36_Phase  as _Phase
  composition [0..*] of ZR_BMD36_Member as _Member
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
