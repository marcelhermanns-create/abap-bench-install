@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D16: member (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD16_Member
  as projection on ZR_BMD16_Member
{
  key MemberUUID,
      ProjectUUID,
      UserName,
      MemberRole,
      Email,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD16_Project
}
