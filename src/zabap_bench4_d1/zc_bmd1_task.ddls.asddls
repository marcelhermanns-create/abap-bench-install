@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D1: task (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD1_Task
  as projection on ZR_BMD1_Task
{
  key TaskUUID,
      PhaseUUID,
      ProjectUUID,
      Title,
      IsDone,
      LocalLastChangedAt,
      _Phase   : redirected to parent ZC_BMD1_Phase,
      _Project : redirected to ZC_BMD1_Project
}
