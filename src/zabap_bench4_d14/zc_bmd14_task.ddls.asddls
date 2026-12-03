@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D14: task (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD14_Task
  as projection on ZR_BMD14_Task
{
  key TaskUUID,
      PhaseUUID,
      ProjectUUID,
      Title,
      IsDone,
      Priority,
      DueDate,
      LocalLastChangedAt,
      _Phase   : redirected to parent ZC_BMD14_Phase,
      _Project : redirected to ZC_BMD14_Project
}
