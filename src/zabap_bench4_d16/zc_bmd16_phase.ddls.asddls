@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D16: phase (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD16_Phase
  as projection on ZR_BMD16_Phase
{
  key PhaseUUID,
      ProjectUUID,
      Title,
      SequenceNo,
      PlannedEnd,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD16_Project,
      _Task    : redirected to composition child ZC_BMD16_Task
}
