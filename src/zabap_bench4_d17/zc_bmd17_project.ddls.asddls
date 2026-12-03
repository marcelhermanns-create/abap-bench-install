@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D17: project (projection)'
@Metadata.allowExtensions: true
define root view entity ZC_BMD17_Project
  provider contract transactional_query
  as projection on ZR_BMD17_Project
{
  key ProjectUUID,
      ProjectID,
      Title,
      Status,
      CreatedBy,
      CreatedAt,
      LastChangedAt,
      LocalLastChangedAt,
      _Phase  : redirected to composition child ZC_BMD17_Phase,
      _Member : redirected to composition child ZC_BMD17_Member
}
