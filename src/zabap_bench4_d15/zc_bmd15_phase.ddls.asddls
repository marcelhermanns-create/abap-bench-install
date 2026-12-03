@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D15: phase (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD15_Phase
  as projection on ZR_BMD15_Phase
{
  key PhaseUUID,
      ProjectUUID,
      Title,
      SequenceNo,
      PlannedEnd,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD15_Project,
      _Task    : redirected to composition child ZC_BMD15_Task
}
