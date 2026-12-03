@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D31: project'
define root view entity ZR_BMD31_Project
  as select from ZI_BMD31_Project
  composition [0..*] of ZR_BMD31_Phase  as _Phase
  composition [0..*] of ZR_BMD31_Member as _Member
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
