@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D15: task (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD15_Task
  as projection on ZR_BMD15_Task
{
  key TaskUUID,
      PhaseUUID,
      ProjectUUID,
      Title,
      IsDone,
      Priority,
      DueDate,
      LocalLastChangedAt,
      _Phase   : redirected to parent ZC_BMD15_Phase,
      _Project : redirected to ZC_BMD15_Project
}
