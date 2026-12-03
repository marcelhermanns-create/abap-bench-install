@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D23: task'
define view entity ZR_BMD23_Task
  as select from ZI_BMD23_Task
  association to parent ZR_BMD23_Phase   as _Phase   on $projection.PhaseUUID = _Phase.PhaseUUID
  association [1..1] to ZR_BMD23_Project as _Project on $projection.ProjectUUID = _Project.ProjectUUID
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
