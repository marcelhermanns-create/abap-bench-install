@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D1: member'
define view entity ZR_BMD1_Member
  as select from ZI_BMD1_Member
  association to parent ZR_BMD1_Project as _Project on $projection.ProjectUUID = _Project.ProjectUUID
{
  key MemberUUID,
      ProjectUUID,
      UserName,
      MemberRole,
      LocalLastChangedAt,
      _Project
}
