@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D19: task'
define view entity ZR_BMD19_Task
  as select from ZI_BMD19_Task
  association to parent ZR_BMD19_Phase   as _Phase   on $projection.PhaseUUID = _Phase.PhaseUUID
  association [1..1] to ZR_BMD19_Project as _Project on $projection.ProjectUUID = _Project.ProjectUUID
{
  key TaskUUID,
      PhaseUUID,
      ProjectUUID,
      Title,
      IsDone,
      Priority,
      DueDate,
      LocalLastChangedAt,
      _Phase,
      _Project
}
