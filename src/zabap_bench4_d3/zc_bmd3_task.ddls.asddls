@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D3: task (projection)'
@Metadata.allowExtensions: true
define view entity ZC_BMD3_Task
  as projection on ZR_BMD3_Task
{
  key TaskUUID,
      PhaseUUID,
      ProjectUUID,
      Title,
      IsDone,
      LocalLastChangedAt,
      _Phase   : redirected to parent ZC_BMD3_Phase,
      _Project : redirected to ZC_BMD3_Project
}
