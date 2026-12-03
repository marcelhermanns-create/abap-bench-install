@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D26: member (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD26_Member
  as projection on ZR_BMD26_Member
{
  key MemberUUID,
      ProjectUUID,
      UserName,
      MemberRole,
      Email,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD26_Project
}
