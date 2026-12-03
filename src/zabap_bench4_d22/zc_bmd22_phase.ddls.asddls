@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D22: phase (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD22_Phase
  as projection on ZR_BMD22_Phase
{
  key PhaseUUID,
      ProjectUUID,
      Title,
      SequenceNo,
      PlannedEnd,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD22_Project,
      _Task    : redirected to composition child ZC_BMD22_Task
}
