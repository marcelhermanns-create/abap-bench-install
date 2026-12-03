@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D11: task'
define view entity ZR_BMD11_Task
  as select from ZI_BMD11_Task
  association to parent ZR_BMD11_Phase   as _Phase   on $projection.PhaseUUID = _Phase.PhaseUUID
  association [1..1] to ZR_BMD11_Project as _Project on $projection.ProjectUUID = _Project.ProjectUUID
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
