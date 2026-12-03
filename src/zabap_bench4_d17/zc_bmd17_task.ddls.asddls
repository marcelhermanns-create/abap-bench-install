@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D17: task (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD17_Task
  as projection on ZR_BMD17_Task
{
  key TaskUUID,
      PhaseUUID,
      ProjectUUID,
      Title,
      IsDone,
      Priority,
      DueDate,
      LocalLastChangedAt,
      _Phase   : redirected to parent ZC_BMD17_Phase,
      _Project : redirected to ZC_BMD17_Project
}
