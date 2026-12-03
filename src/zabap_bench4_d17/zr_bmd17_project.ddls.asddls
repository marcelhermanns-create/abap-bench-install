@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D17: project'
define root view entity ZR_BMD17_Project
  as select from ZI_BMD17_Project
  composition [0..*] of ZR_BMD17_Phase  as _Phase
  composition [0..*] of ZR_BMD17_Member as _Member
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
