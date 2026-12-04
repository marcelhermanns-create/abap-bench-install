@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D33: phase (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD33_Phase
  as projection on ZR_BMD33_Phase
{
  key PhaseUUID,
      ProjectUUID,
      Title,
      SequenceNo,
      PlannedEnd,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD33_Project,
      _Task    : redirected to composition child ZC_BMD33_Task
}
