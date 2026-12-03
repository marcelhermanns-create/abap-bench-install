@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D25: project'
define root view entity ZR_BMD25_Project
  as select from ZI_BMD25_Project
  composition [0..*] of ZR_BMD25_Phase  as _Phase
  composition [0..*] of ZR_BMD25_Member as _Member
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
