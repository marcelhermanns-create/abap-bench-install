@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D26: task (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD26_Task
  as projection on ZR_BMD26_Task
{
  key TaskUUID,
      PhaseUUID,
      ProjectUUID,
      Title,
      IsDone,
      Priority,
      DueDate,
      LocalLastChangedAt,
      _Phase   : redirected to parent ZC_BMD26_Phase,
      _Project : redirected to ZC_BMD26_Project
}
