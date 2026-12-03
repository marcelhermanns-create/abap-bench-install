@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D31: member'
define view entity ZR_BMD31_Member
  as select from ZI_BMD31_Member
  association to parent ZR_BMD31_Project as _Project on $projection.ProjectUUID = _Project.ProjectUUID
{
  key MemberUUID,
      ProjectUUID,
      UserName,
      MemberRole,
      Email,
      LocalLastChangedAt,
      _Project
}
