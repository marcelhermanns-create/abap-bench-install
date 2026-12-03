@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D2: project (projection)'
@Metadata.allowExtensions: true
define root view entity ZC_BMD2_Project
  provider contract transactional_query
  as projection on ZR_BMD2_Project
{
  key ProjectUUID,
      ProjectID,
      Title,
      Status,
      CreatedBy,
      CreatedAt,
      LastChangedAt,
      LocalLastChangedAt,
      _Phase  : redirected to composition child ZC_BMD2_Phase,
      _Member : redirected to composition child ZC_BMD2_Member
}
