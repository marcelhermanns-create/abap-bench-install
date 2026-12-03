@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D4: member (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD4_Member
  as projection on ZR_BMD4_Member
{
  key MemberUUID,
      ProjectUUID,
      UserName,
      MemberRole,
      Email,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD4_Project
}
