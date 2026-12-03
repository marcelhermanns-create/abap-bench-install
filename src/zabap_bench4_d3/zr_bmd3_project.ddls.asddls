@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D3: project'
define root view entity ZR_BMD3_Project
  as select from ZI_BMD3_Project
  composition [0..*] of ZR_BMD3_Phase  as _Phase
  composition [0..*] of ZR_BMD3_Member as _Member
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
