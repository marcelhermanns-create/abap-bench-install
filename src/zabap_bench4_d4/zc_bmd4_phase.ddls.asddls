@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D4: phase (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD4_Phase
  as projection on ZR_BMD4_Phase
{
  key PhaseUUID,
      ProjectUUID,
      Title,
      SequenceNo,
      PlannedEnd,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD4_Project,
      _Task    : redirected to composition child ZC_BMD4_Task
}
