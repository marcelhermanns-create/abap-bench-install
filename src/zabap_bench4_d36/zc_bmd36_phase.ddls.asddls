@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D36: phase (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD36_Phase
  as projection on ZR_BMD36_Phase
{
  key PhaseUUID,
      ProjectUUID,
      Title,
      SequenceNo,
      PlannedEnd,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD36_Project,
      _Task    : redirected to composition child ZC_BMD36_Task
}
