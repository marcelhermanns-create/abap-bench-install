@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D3: phase (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD3_Phase
  as projection on ZR_BMD3_Phase
{
  key PhaseUUID,
      ProjectUUID,
      Title,
      SequenceNo,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD3_Project,
      _Task    : redirected to composition child ZC_BMD3_Task
}
