@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D16: task (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD16_Task
  as projection on ZR_BMD16_Task
{
  key TaskUUID,
      PhaseUUID,
      ProjectUUID,
      Title,
      IsDone,
      Priority,
      DueDate,
      LocalLastChangedAt,
      _Phase   : redirected to parent ZC_BMD16_Phase,
      _Project : redirected to ZC_BMD16_Project
}
