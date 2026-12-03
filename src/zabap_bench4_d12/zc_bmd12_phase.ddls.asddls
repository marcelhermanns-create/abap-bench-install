@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D12: phase (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD12_Phase
  as projection on ZR_BMD12_Phase
{
  key PhaseUUID,
      ProjectUUID,
      Title,
      SequenceNo,
      PlannedEnd,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD12_Project,
      _Task    : redirected to composition child ZC_BMD12_Task
}
