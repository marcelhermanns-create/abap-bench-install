@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D32: project (projection)'
@Metadata.allowExtensions: true
define root view entity ZC_BMD32_Project
  provider contract transactional_query
  as projection on ZR_BMD32_Project
{
  key ProjectUUID,
      ProjectID,
      Title,
      Status,
      CreatedBy,
      CreatedAt,
      LastChangedAt,
      LocalLastChangedAt,
      _Phase  : redirected to composition child ZC_BMD32_Phase,
      _Member : redirected to composition child ZC_BMD32_Member
}
