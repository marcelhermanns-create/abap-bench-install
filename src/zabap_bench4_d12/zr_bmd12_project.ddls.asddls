@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D12: project'
define root view entity ZR_BMD12_Project
  as select from ZI_BMD12_Project
  composition [0..*] of ZR_BMD12_Phase  as _Phase
  composition [0..*] of ZR_BMD12_Member as _Member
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
