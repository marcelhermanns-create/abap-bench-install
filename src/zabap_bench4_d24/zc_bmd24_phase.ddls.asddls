@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D24: phase (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD24_Phase
  as projection on ZR_BMD24_Phase
{
  key PhaseUUID,
      ProjectUUID,
      Title,
      SequenceNo,
      PlannedEnd,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD24_Project,
      _Task    : redirected to composition child ZC_BMD24_Task
}
