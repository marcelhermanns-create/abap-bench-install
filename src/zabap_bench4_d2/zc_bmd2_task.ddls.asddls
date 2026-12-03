@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D2: task (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD2_Task
  as projection on ZR_BMD2_Task
{
  key TaskUUID,
      PhaseUUID,
      ProjectUUID,
      Title,
      IsDone,
      LocalLastChangedAt,
      _Phase   : redirected to parent ZC_BMD2_Phase,
      _Project : redirected to ZC_BMD2_Project
}
