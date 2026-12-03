@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D19: member (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD19_Member
  as projection on ZR_BMD19_Member
{
  key MemberUUID,
      ProjectUUID,
      UserName,
      MemberRole,
      Email,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD19_Project
}
