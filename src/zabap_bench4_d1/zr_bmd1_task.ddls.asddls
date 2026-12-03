@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D1: task'
define view entity ZR_BMD1_Task
  as select from ZI_BMD1_Task
  association to parent ZR_BMD1_Phase   as _Phase   on $projection.PhaseUUID = _Phase.PhaseUUID
  association [1..1] to ZR_BMD1_Project as _Project on $projection.ProjectUUID = _Project.ProjectUUID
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
