@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark D2: phase (basic)'
define view entity ZI_BMD2_Phase
  as select from zbmd2_phs
{
  key phase_uuid            as PhaseUUID,
      project_uuid          as ProjectUUID,
      title                 as Title,
      sequence_no           as SequenceNo,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt
}
