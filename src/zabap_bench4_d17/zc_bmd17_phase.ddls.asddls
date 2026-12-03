@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D17: phase (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD17_Phase
  as projection on ZR_BMD17_Phase
{
  key PhaseUUID,
      ProjectUUID,
      Title,
      SequenceNo,
      PlannedEnd,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD17_Project,
      _Task    : redirected to composition child ZC_BMD17_Task
}
