@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D18: task (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD18_Task
  as projection on ZR_BMD18_Task
{
  key TaskUUID,
      PhaseUUID,
      ProjectUUID,
      Title,
      IsDone,
      Priority,
      DueDate,
      LocalLastChangedAt,
      _Phase   : redirected to parent ZC_BMD18_Phase,
      _Project : redirected to ZC_BMD18_Project
}
