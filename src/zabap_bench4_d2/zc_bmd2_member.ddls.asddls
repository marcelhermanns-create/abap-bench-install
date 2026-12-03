@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D2: member (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD2_Member
  as projection on ZR_BMD2_Member
{
  key MemberUUID,
      ProjectUUID,
      UserName,
      MemberRole,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD2_Project
}
