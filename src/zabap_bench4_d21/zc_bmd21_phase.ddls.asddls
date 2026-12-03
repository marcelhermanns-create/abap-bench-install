@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D21: phase (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD21_Phase
  as projection on ZR_BMD21_Phase
{
  key PhaseUUID,
      ProjectUUID,
      Title,
      SequenceNo,
      PlannedEnd,
      LocalLastChangedAt,
      _Project : redirected to parent ZC_BMD21_Project,
      _Task    : redirected to composition child ZC_BMD21_Task
}
