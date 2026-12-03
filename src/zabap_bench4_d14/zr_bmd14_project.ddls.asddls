@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D14: project'
define root view entity ZR_BMD14_Project
  as select from ZI_BMD14_Project
  composition [0..*] of ZR_BMD14_Phase  as _Phase
  composition [0..*] of ZR_BMD14_Member as _Member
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
