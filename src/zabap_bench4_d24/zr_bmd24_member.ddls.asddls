@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D24: member'
define view entity ZR_BMD24_Member
  as select from ZI_BMD24_Member
  association to parent ZR_BMD24_Project as _Project on $projection.ProjectUUID = _Project.ProjectUUID
{
  key MemberUUID,
      ProjectUUID,
      UserName,
      MemberRole,
      Email,
      LocalLastChangedAt,
      _Project
}
