@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D35: phase'
define view entity ZR_BMD35_Phase
  as select from ZI_BMD35_Phase
  association to parent ZR_BMD35_Project as _Project on $projection.ProjectUUID = _Project.ProjectUUID
  composition [0..*] of ZR_BMD35_Task    as _Task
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
