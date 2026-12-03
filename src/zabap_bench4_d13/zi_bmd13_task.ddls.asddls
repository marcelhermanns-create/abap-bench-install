@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D13: task (basic)'
define view entity ZI_BMD13_Task
  as select from zbmd13_tsk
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
