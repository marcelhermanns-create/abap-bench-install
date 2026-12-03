@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D11: member (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD11_Member
  as projection on ZR_BMD11_Member
{
  key MemberUUID,
      ProjectUUID,
      UserName,
      MemberRole,
      Email,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD11_Project
}
