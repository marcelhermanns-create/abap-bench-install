@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D35: member'
define view entity ZR_BMD35_Member
  as select from ZI_BMD35_Member
  association to parent ZR_BMD35_Project as _Project on $projection.ProjectUUID = _Project.ProjectUUID
{
  key MemberUUID,
      ProjectUUID,
      UserName,
      MemberRole,
      Email,
      LocalLastChangedAt,
      _Project
}
