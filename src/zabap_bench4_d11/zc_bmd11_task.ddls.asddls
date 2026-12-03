@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D11: task (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD11_Task
  as projection on ZR_BMD11_Task
{
  key TaskUUID,
      PhaseUUID,
      ProjectUUID,
      Title,
      IsDone,
      Priority,
      DueDate,
      LocalLastChangedAt,
      _Phase   : redirected to parent ZC_BMD11_Phase,
      _Project : redirected to ZC_BMD11_Project
}
