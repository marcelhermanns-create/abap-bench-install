@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D35: project'
define root view entity ZR_BMD35_Project
  as select from ZI_BMD35_Project
  composition [0..*] of ZR_BMD35_Phase  as _Phase
  composition [0..*] of ZR_BMD35_Member as _Member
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
