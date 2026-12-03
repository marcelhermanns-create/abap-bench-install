@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D31: phase (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD31_Phase
  as projection on ZR_BMD31_Phase
{
  key PhaseUUID,
      ProjectUUID,
      Title,
      SequenceNo,
      PlannedEnd,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD31_Project,
      _Task    : redirected to composition child ZC_BMD31_Task
}
