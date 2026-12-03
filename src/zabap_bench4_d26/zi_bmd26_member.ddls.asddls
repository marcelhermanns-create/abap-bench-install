@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D26: member (basic)'
define view entity ZI_BMD26_Member
  as select from zbmd26_mbr
{
  key member_uuid           as MemberUUID,
      project_uuid          as ProjectUUID,
      user_name             as UserName,
      member_role           as MemberRole,
      email                 as Email,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt
}
