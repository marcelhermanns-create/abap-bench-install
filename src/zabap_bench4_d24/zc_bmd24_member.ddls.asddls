@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D24: member (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD24_Member
  as projection on ZR_BMD24_Member
{
  key MemberUUID,
      ProjectUUID,
      UserName,
      MemberRole,
      Email,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD24_Project
}
