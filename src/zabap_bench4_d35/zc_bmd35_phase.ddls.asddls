@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D35: phase (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD35_Phase
  as projection on ZR_BMD35_Phase
{
  key PhaseUUID,
      ProjectUUID,
      Title,
      SequenceNo,
      PlannedEnd,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD35_Project,
      _Task    : redirected to composition child ZC_BMD35_Task
}
