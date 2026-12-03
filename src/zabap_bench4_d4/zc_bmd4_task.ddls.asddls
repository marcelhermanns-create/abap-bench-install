@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D4: task (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD4_Task
  as projection on ZR_BMD4_Task
{
  key TaskUUID,
      PhaseUUID,
      ProjectUUID,
      Title,
      IsDone,
      Priority,
      DueDate,
      LocalLastChangedAt,
      _Phase   : redirected to parent ZC_BMD4_Phase,
      _Project : redirected to ZC_BMD4_Project
}
