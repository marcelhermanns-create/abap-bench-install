@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D34: project'
define root view entity ZR_BMD34_Project
  as select from ZI_BMD34_Project
  composition [0..*] of ZR_BMD34_Phase  as _Phase
  composition [0..*] of ZR_BMD34_Member as _Member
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
