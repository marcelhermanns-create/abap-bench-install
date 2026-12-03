@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D2: project'
define root view entity ZR_BMD2_Project
  as select from ZI_BMD2_Project
  composition [0..*] of ZR_BMD2_Phase  as _Phase
  composition [0..*] of ZR_BMD2_Member as _Member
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
