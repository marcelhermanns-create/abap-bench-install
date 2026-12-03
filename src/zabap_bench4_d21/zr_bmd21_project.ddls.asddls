@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D21: project'
define root view entity ZR_BMD21_Project
  as select from ZI_BMD21_Project
  composition [0..*] of ZR_BMD21_Phase  as _Phase
  composition [0..*] of ZR_BMD21_Member as _Member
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
