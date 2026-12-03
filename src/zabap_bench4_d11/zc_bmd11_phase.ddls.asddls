@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D11: phase (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD11_Phase
  as projection on ZR_BMD11_Phase
{
  key PhaseUUID,
      ProjectUUID,
      Title,
      SequenceNo,
      PlannedEnd,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD11_Project,
      _Task    : redirected to composition child ZC_BMD11_Task
}
