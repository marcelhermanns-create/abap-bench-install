@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D25: member'
define view entity ZR_BMD25_Member
  as select from ZI_BMD25_Member
  association to parent ZR_BMD25_Project as _Project on $projection.ProjectUUID = _Project.ProjectUUID
{
  key MemberUUID,
      ProjectUUID,
      UserName,
      MemberRole,
      Email,
      LocalLastChangedAt,
      _Project
}
