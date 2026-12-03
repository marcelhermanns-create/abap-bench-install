@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D21: member (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD21_Member
  as projection on ZR_BMD21_Member
{
  key MemberUUID,
      ProjectUUID,
      UserName,
      MemberRole,
      Email,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD21_Project
}
