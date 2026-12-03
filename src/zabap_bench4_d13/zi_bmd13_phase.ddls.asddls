@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D13: phase (basic)'
define view entity ZI_BMD13_Phase
  as select from zbmd13_phs
{
  key phase_uuid            as PhaseUUID,
      project_uuid          as ProjectUUID,
      title                 as Title,
      sequence_no           as SequenceNo,
      planned_end           as PlannedEnd,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt
}
