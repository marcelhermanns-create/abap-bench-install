@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D25: phase (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD25_Phase
  as projection on ZR_BMD25_Phase
{
  key PhaseUUID,
      ProjectUUID,
      Title,
      SequenceNo,
      PlannedEnd,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD25_Project,
      _Task    : redirected to composition child ZC_BMD25_Task
}
