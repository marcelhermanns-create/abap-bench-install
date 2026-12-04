@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D36: project (projection)'
@Metadata.allowExtensions: true
define root view entity ZC_BMD36_Project
  provider contract transactional_query
  as projection on ZR_BMD36_Project
{
  key ProjectUUID,
      ProjectID,
      Title,
      Status,
      CreatedBy,
      CreatedAt,
      LastChangedAt,
      LocalLastChangedAt,
      _Phase  : redirected to composition child ZC_BMD36_Phase,
      _Member : redirected to composition child ZC_BMD36_Member
}
