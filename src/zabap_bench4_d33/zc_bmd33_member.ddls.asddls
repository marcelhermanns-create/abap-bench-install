@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D33: member (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD33_Member
  as projection on ZR_BMD33_Member
{
  key MemberUUID,
      ProjectUUID,
      UserName,
      MemberRole,
      Email,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD33_Project
}
