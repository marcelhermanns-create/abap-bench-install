@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D17: member (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD17_Member
  as projection on ZR_BMD17_Member
{
  key MemberUUID,
      ProjectUUID,
      UserName,
      MemberRole,
      Email,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD17_Project
}
