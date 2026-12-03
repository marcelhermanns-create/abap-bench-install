@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D18: member (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD18_Member
  as projection on ZR_BMD18_Member
{
  key MemberUUID,
      ProjectUUID,
      UserName,
      MemberRole,
      Email,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD18_Project
}
