@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D15: member (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD15_Member
  as projection on ZR_BMD15_Member
{
  key MemberUUID,
      ProjectUUID,
      UserName,
      MemberRole,
      Email,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD15_Project
}
