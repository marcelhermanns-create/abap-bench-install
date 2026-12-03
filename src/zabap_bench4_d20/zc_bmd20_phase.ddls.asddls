@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D20: phase (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD20_Phase
  as projection on ZR_BMD20_Phase
{
  key PhaseUUID,
      ProjectUUID,
      Title,
      SequenceNo,
      PlannedEnd,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD20_Project,
      _Task    : redirected to composition child ZC_BMD20_Task
}
