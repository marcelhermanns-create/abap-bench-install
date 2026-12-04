@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D33: task (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD33_Task
  as projection on ZR_BMD33_Task
{
  key TaskUUID,
      PhaseUUID,
      ProjectUUID,
      Title,
      IsDone,
      Priority,
      DueDate,
      LocalLastChangedAt,
      _Phase   : redirected to parent ZC_BMD33_Phase,
      _Project : redirected to ZC_BMD33_Project
}
