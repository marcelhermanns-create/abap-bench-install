@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D31: task (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD31_Task
  as projection on ZR_BMD31_Task
{
  key TaskUUID,
      PhaseUUID,
      ProjectUUID,
      Title,
      IsDone,
      Priority,
      DueDate,
      LocalLastChangedAt,
      _Phase   : redirected to parent ZC_BMD31_Phase,
      _Project : redirected to ZC_BMD31_Project
}
