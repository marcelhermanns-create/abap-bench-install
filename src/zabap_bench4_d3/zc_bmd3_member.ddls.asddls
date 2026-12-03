@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D3: member (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD3_Member
  as projection on ZR_BMD3_Member
{
  key MemberUUID,
      ProjectUUID,
      UserName,
      MemberRole,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD3_Project
}
