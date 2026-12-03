@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D14: member'
define view entity ZR_BMD14_Member
  as select from ZI_BMD14_Member
  association to parent ZR_BMD14_Project as _Project on $projection.ProjectUUID = _Project.ProjectUUID
{
  key MemberUUID,
      ProjectUUID,
      UserName,
      MemberRole,
      Email,
      LocalLastChangedAt,
      _Project
}
