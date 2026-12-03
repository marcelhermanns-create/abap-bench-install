@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D13: task (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD13_Task
  as projection on ZR_BMD13_Task
{
  key TaskUUID,
      PhaseUUID,
      ProjectUUID,
      Title,
      IsDone,
      Priority,
      DueDate,
      LocalLastChangedAt,
      _Phase   : redirected to parent ZC_BMD13_Phase,
      _Project : redirected to ZC_BMD13_Project
}
