@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D14: phase (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD14_Phase
  as projection on ZR_BMD14_Phase
{
  key PhaseUUID,
      ProjectUUID,
      Title,
      SequenceNo,
      PlannedEnd,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD14_Project,
      _Task    : redirected to composition child ZC_BMD14_Task
}
