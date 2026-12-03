@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D2: phase (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD2_Phase
  as projection on ZR_BMD2_Phase
{
  key PhaseUUID,
      ProjectUUID,
      Title,
      SequenceNo,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD2_Project,
      _Task    : redirected to composition child ZC_BMD2_Task
}
