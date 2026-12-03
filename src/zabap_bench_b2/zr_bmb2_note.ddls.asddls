@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark B2: note'
define root view entity ZR_BMB2_NOTE
  as select from zbmb2_note
{
  key note_uuid          as NoteUuid,
      title              as Title,
      status             as Status,
      @Semantics.user.createdBy: true
      created_by         as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at         as CreatedAt,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at    as LastChangedAt,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed as LocalLastChanged
}
