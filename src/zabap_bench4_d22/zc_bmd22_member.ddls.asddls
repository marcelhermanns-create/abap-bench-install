@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D22: member (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD22_Member
  as projection on ZR_BMD22_Member
{
  key MemberUUID,
      ProjectUUID,
      UserName,
      MemberRole,
      Email,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD22_Project
}
