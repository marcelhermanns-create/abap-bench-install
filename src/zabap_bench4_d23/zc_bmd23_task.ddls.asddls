@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D23: task (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD23_Task
  as projection on ZR_BMD23_Task
{
  key TaskUUID,
      PhaseUUID,
      ProjectUUID,
      Title,
      IsDone,
      Priority,
      DueDate,
      LocalLastChangedAt,
      _Phase   : redirected to parent ZC_BMD23_Phase,
      _Project : redirected to ZC_BMD23_Project
}
