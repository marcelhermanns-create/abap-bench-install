@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D32: phase (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD32_Phase
  as projection on ZR_BMD32_Phase
{
  key PhaseUUID,
      ProjectUUID,
      Title,
      SequenceNo,
      PlannedEnd,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD32_Project,
      _Task    : redirected to composition child ZC_BMD32_Task
}
