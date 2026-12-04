@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D34: phase (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD34_Phase
  as projection on ZR_BMD34_Phase
{
  key PhaseUUID,
      ProjectUUID,
      Title,
      SequenceNo,
      PlannedEnd,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD34_Project,
      _Task    : redirected to composition child ZC_BMD34_Task
}
