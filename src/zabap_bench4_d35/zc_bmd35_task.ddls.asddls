@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D35: task (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD35_Task
  as projection on ZR_BMD35_Task
{
  key TaskUUID,
      PhaseUUID,
      ProjectUUID,
      Title,
      IsDone,
      Priority,
      DueDate,
      LocalLastChangedAt,
      _Phase   : redirected to parent ZC_BMD35_Phase,
      _Project : redirected to ZC_BMD35_Project
}
