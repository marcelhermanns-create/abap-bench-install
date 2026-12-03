@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D19: phase (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD19_Phase
  as projection on ZR_BMD19_Phase
{
  key PhaseUUID,
      ProjectUUID,
      Title,
      SequenceNo,
      PlannedEnd,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD19_Project,
      _Task    : redirected to composition child ZC_BMD19_Task
}
