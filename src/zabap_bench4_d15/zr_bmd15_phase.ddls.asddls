@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D15: phase'
define view entity ZR_BMD15_Phase
  as select from ZI_BMD15_Phase
  association to parent ZR_BMD15_Project as _Project on $projection.ProjectUUID = _Project.ProjectUUID
  composition [0..*] of ZR_BMD15_Task    as _Task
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
