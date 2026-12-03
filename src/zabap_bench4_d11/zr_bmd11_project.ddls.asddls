@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D11: project'
define root view entity ZR_BMD11_Project
  as select from ZI_BMD11_Project
  composition [0..*] of ZR_BMD11_Phase  as _Phase
  composition [0..*] of ZR_BMD11_Member as _Member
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
