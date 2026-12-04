@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D34: task (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD34_Task
  as projection on ZR_BMD34_Task
{
  key TaskUUID,
      PhaseUUID,
      ProjectUUID,
      Title,
      IsDone,
      Priority,
      DueDate,
      LocalLastChangedAt,
      _Phase   : redirected to parent ZC_BMD34_Phase,
      _Project : redirected to ZC_BMD34_Project
}
