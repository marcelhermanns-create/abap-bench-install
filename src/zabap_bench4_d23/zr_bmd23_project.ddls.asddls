@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D23: project'
define root view entity ZR_BMD23_Project
  as select from ZI_BMD23_Project
  composition [0..*] of ZR_BMD23_Phase  as _Phase
  composition [0..*] of ZR_BMD23_Member as _Member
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
