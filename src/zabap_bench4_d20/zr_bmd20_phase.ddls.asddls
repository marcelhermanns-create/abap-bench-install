@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D20: phase'
define view entity ZR_BMD20_Phase
  as select from ZI_BMD20_Phase
  association to parent ZR_BMD20_Project as _Project on $projection.ProjectUUID = _Project.ProjectUUID
  composition [0..*] of ZR_BMD20_Task    as _Task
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
