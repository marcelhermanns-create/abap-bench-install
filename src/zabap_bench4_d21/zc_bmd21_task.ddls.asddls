@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D21: task (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD21_Task
  as projection on ZR_BMD21_Task
{
  key TaskUUID,
      PhaseUUID,
      ProjectUUID,
      Title,
      IsDone,
      Priority,
      DueDate,
      LocalLastChangedAt,
      _Phase   : redirected to parent ZC_BMD21_Phase,
      _Project : redirected to ZC_BMD21_Project
}
