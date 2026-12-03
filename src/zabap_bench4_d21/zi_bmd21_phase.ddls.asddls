@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D21: phase (basic)'
define view entity ZI_BMD21_Phase
  as select from zbmd21_phs
{
  key phase_uuid            as PhaseUUID,
      project_uuid          as ProjectUUID,
      title                 as Title,
      sequence_no           as SequenceNo,
      planned_end           as PlannedEnd,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt
}
