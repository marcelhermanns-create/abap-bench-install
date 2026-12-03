@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D13: phase (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD13_Phase
  as projection on ZR_BMD13_Phase
{
  key PhaseUUID,
      ProjectUUID,
      Title,
      SequenceNo,
      PlannedEnd,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD13_Project,
      _Task    : redirected to composition child ZC_BMD13_Task
}
