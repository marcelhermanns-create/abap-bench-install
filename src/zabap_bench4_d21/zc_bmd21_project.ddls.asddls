@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D21: project (projection)'
@Metadata.allowExtensions: true
define root view entity ZC_BMD21_Project
  provider contract transactional_query
  as projection on ZR_BMD21_Project
{
  key ProjectUUID,
      ProjectID,
      Title,
      Status,
      CreatedBy,
      CreatedAt,
      LastChangedAt,
      LocalLastChangedAt,
      _Phase  : redirected to composition child ZC_BMD21_Phase,
      _Member : redirected to composition child ZC_BMD21_Member
}
