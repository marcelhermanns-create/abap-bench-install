@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D12: task (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD12_Task
  as projection on ZR_BMD12_Task
{
  key TaskUUID,
      PhaseUUID,
      ProjectUUID,
      Title,
      IsDone,
      Priority,
      DueDate,
      LocalLastChangedAt,
      _Phase   : redirected to parent ZC_BMD12_Phase,
      _Project : redirected to ZC_BMD12_Project
}
