@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D3: phase'
define view entity ZR_BMD3_Phase
  as select from ZI_BMD3_Phase
  association to parent ZR_BMD3_Project as _Project on $projection.ProjectUUID = _Project.ProjectUUID
  composition [0..*] of ZR_BMD3_Task    as _Task
{
  key PhaseUUID,
      ProjectUUID,
      Title,
      SequenceNo,
      LocalLastChangedAt,
      _Project,
      _Task
}
