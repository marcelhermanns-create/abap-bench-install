@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D26: project'
define root view entity ZR_BMD26_Project
  as select from ZI_BMD26_Project
  composition [0..*] of ZR_BMD26_Phase  as _Phase
  composition [0..*] of ZR_BMD26_Member as _Member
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
