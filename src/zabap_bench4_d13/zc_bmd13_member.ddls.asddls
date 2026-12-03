@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D13: member (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD13_Member
  as projection on ZR_BMD13_Member
{
  key MemberUUID,
      ProjectUUID,
      UserName,
      MemberRole,
      Email,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD13_Project
}
