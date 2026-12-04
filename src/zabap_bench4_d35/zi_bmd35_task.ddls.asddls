@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D35: task (basic)'
define view entity ZI_BMD35_Task
  as select from zbmd35_tsk
{
  key task_uuid             as TaskUUID,
      phase_uuid            as PhaseUUID,
      project_uuid          as ProjectUUID,
      title                 as Title,
      is_done               as IsDone,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt
}
