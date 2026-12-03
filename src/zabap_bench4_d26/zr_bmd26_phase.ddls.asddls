@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D26: phase'
define view entity ZR_BMD26_Phase
  as select from ZI_BMD26_Phase
  association to parent ZR_BMD26_Project as _Project on $projection.ProjectUUID = _Project.ProjectUUID
  composition [0..*] of ZR_BMD26_Task    as _Task
{
  key PhaseUUID,
      ProjectUUID,
      Title,
      SequenceNo,
      PlannedEnd,
      LocalLastChangedAt,
      _Project,
      _Task
}
