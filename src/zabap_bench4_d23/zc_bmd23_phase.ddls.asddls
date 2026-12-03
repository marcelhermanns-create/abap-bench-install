@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D23: phase (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD23_Phase
  as projection on ZR_BMD23_Phase
{
  key PhaseUUID,
      ProjectUUID,
      Title,
      SequenceNo,
      PlannedEnd,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD23_Project,
      _Task    : redirected to composition child ZC_BMD23_Task
}
