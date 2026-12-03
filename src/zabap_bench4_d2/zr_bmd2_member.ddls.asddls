@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D2: member'
define view entity ZR_BMD2_Member
  as select from ZI_BMD2_Member
  association to parent ZR_BMD2_Project as _Project on $projection.ProjectUUID = _Project.ProjectUUID
{
  key MemberUUID,
      ProjectUUID,
      UserName,
      MemberRole,
      LocalLastChangedAt,
      _Project
}
