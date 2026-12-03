@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D22: task (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD22_Task
  as projection on ZR_BMD22_Task
{
  key TaskUUID,
      PhaseUUID,
      ProjectUUID,
      Title,
      IsDone,
      Priority,
      DueDate,
      LocalLastChangedAt,
      _Phase   : redirected to parent ZC_BMD22_Phase,
      _Project : redirected to ZC_BMD22_Project
}
