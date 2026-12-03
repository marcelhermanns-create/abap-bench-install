@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D18: project (projection)'
@Metadata.allowExtensions: true
define root view entity ZC_BMD18_Project
  provider contract transactional_query
  as projection on ZR_BMD18_Project
{
  key ProjectUUID,
      ProjectID,
      Title,
      Status,
      CreatedBy,
      CreatedAt,
      LastChangedAt,
      LocalLastChangedAt,
      _Phase  : redirected to composition child ZC_BMD18_Phase,
      _Member : redirected to composition child ZC_BMD18_Member
}
