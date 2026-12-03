@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D3: member'
define view entity ZR_BMD3_Member
  as select from ZI_BMD3_Member
  association to parent ZR_BMD3_Project as _Project on $projection.ProjectUUID = _Project.ProjectUUID
{
  key MemberUUID,
      ProjectUUID,
      UserName,
      MemberRole,
      LocalLastChangedAt,
      _Project
}
