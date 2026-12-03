@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D18: phase (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD18_Phase
  as projection on ZR_BMD18_Phase
{
  key PhaseUUID,
      ProjectUUID,
      Title,
      SequenceNo,
      PlannedEnd,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD18_Project,
      _Task    : redirected to composition child ZC_BMD18_Task
}
