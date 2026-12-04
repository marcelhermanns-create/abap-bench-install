@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D32: task (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD32_Task
  as projection on ZR_BMD32_Task
{
  key TaskUUID,
      PhaseUUID,
      ProjectUUID,
      Title,
      IsDone,
      Priority,
      DueDate,
      LocalLastChangedAt,
      _Phase   : redirected to parent ZC_BMD32_Phase,
      _Project : redirected to ZC_BMD32_Project
}
