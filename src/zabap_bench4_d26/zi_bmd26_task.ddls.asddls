@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D26: task (basic)'
define view entity ZI_BMD26_Task
  as select from zbmd26_tsk
{
  key task_uuid             as TaskUUID,
      phase_uuid            as PhaseUUID,
      project_uuid          as ProjectUUID,
      title                 as Title,
      is_done               as IsDone,
      priority              as Priority,
      due_date              as DueDate,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt
}
