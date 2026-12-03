@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D23: member (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD23_Member
  as projection on ZR_BMD23_Member
{
  key MemberUUID,
      ProjectUUID,
      UserName,
      MemberRole,
      Email,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD23_Project
}
