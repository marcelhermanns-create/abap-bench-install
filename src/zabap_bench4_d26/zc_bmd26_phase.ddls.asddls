@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D26: phase (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD26_Phase
  as projection on ZR_BMD26_Phase
{
  key PhaseUUID,
      ProjectUUID,
      Title,
      SequenceNo,
      PlannedEnd,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD26_Project,
      _Task    : redirected to composition child ZC_BMD26_Task
}
