@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D36: member (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD36_Member
  as projection on ZR_BMD36_Member
{
  key MemberUUID,
      ProjectUUID,
      UserName,
      MemberRole,
      Email,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD36_Project
}
