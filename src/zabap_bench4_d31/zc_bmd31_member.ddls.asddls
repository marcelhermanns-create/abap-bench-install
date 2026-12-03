@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D31: member (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD31_Member
  as projection on ZR_BMD31_Member
{
  key MemberUUID,
      ProjectUUID,
      UserName,
      MemberRole,
      Email,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD31_Project
}
