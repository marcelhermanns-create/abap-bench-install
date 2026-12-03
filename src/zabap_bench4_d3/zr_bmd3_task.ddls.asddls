@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D3: task'
define view entity ZR_BMD3_Task
  as select from ZI_BMD3_Task
  association to parent ZR_BMD3_Phase   as _Phase   on $projection.PhaseUUID = _Phase.PhaseUUID
  association [1..1] to ZR_BMD3_Project as _Project on $projection.ProjectUUID = _Project.ProjectUUID
{
  key TaskUUID,
      PhaseUUID,
      ProjectUUID,
      Title,
      IsDone,
      LocalLastChangedAt,
      _Phase,
      _Project
}
