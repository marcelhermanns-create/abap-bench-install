@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D20: member (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD20_Member
  as projection on ZR_BMD20_Member
{
  key MemberUUID,
      ProjectUUID,
      UserName,
      MemberRole,
      Email,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD20_Project
}
