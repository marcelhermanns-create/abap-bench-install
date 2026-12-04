@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D36: task (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD36_Task
  as projection on ZR_BMD36_Task
{
  key TaskUUID,
      PhaseUUID,
      ProjectUUID,
      Title,
      IsDone,
      Priority,
      DueDate,
      LocalLastChangedAt,
      _Phase   : redirected to parent ZC_BMD36_Phase,
      _Project : redirected to ZC_BMD36_Project
}
