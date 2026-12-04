@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D34: phase (basic)'
define view entity ZI_BMD34_Phase
  as select from zbmd34_phs
{
  key phase_uuid            as PhaseUUID,
      project_uuid          as ProjectUUID,
      title                 as Title,
      sequence_no           as SequenceNo,
      planned_end           as PlannedEnd,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt
}
