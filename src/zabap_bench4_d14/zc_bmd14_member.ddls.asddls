@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D14: member (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD14_Member
  as projection on ZR_BMD14_Member
{
  key MemberUUID,
      ProjectUUID,
      UserName,
      MemberRole,
      Email,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD14_Project
}
