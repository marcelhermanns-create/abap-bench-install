@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D24: task (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD24_Task
  as projection on ZR_BMD24_Task
{
  key TaskUUID,
      PhaseUUID,
      ProjectUUID,
      Title,
      IsDone,
      Priority,
      DueDate,
      LocalLastChangedAt,
      _Phase   : redirected to parent ZC_BMD24_Phase,
      _Project : redirected to ZC_BMD24_Project
}
