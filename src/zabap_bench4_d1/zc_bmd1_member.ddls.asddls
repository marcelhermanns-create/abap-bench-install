@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D1: member (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD1_Member
  as projection on ZR_BMD1_Member
{
  key MemberUUID,
      ProjectUUID,
      UserName,
      MemberRole,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD1_Project
}
