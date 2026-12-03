@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D19: task (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD19_Task
  as projection on ZR_BMD19_Task
{
  key TaskUUID,
      PhaseUUID,
      ProjectUUID,
      Title,
      IsDone,
      Priority,
      DueDate,
      LocalLastChangedAt,
      _Phase   : redirected to parent ZC_BMD19_Phase,
      _Project : redirected to ZC_BMD19_Project
}
