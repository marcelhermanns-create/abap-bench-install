@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D20: task (basic)'
define view entity ZI_BMD20_Task
  as select from zbmd20_tsk
{
  key task_uuid             as TaskUUID,
      phase_uuid            as PhaseUUID,
      project_uuid          as ProjectUUID,
      title                 as Title,
      is_done               as IsDone,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt
}
