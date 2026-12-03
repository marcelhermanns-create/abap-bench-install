@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D20: task (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD20_Task
  as projection on ZR_BMD20_Task
{
  key TaskUUID,
      PhaseUUID,
      ProjectUUID,
      Title,
      IsDone,
      Priority,
      DueDate,
      LocalLastChangedAt,
      _Phase   : redirected to parent ZC_BMD20_Phase,
      _Project : redirected to ZC_BMD20_Project
}
