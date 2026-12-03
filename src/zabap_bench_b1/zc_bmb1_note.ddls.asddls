@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark B1: note (projection)'
@Metadata.allowExtensions: true
define root view entity ZC_BMB1_NOTE
  provider contract transactional_query
  as projection on ZR_BMB1_NOTE
{
  key NoteUuid,
      Title,
      Status,
      CreatedBy,
      CreatedAt,
      LastChangedAt,
      LocalLastChanged
}
