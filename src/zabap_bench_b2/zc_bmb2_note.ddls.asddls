@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark B2: note (projection)'
@Metadata.allowExtensions: true
define root view entity ZC_BMB2_NOTE
  provider contract transactional_query
  as projection on ZR_BMB2_NOTE
{
  key NoteUuid,
      Title,
      Status,
      CreatedBy,
      CreatedAt,
      LastChangedAt,
      LocalLastChanged
}
