@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D22: phase'
define view entity ZR_BMD22_Phase
  as select from ZI_BMD22_Phase
  association to parent ZR_BMD22_Project as _Project on $projection.ProjectUUID = _Project.ProjectUUID
  composition [0..*] of ZR_BMD22_Task    as _Task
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
