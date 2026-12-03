@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D2: phase'
define view entity ZR_BMD2_Phase
  as select from ZI_BMD2_Phase
  association to parent ZR_BMD2_Project as _Project on $projection.ProjectUUID = _Project.ProjectUUID
  composition [0..*] of ZR_BMD2_Task    as _Task
{
  key PhaseUUID,
      ProjectUUID,
      Title,
      SequenceNo,
      LocalLastChangedAt,
      _Project,
      _Task
}
