@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Benchmark C2: note (projection)'
@Metadata.allowExtensions: true
define root view entity ZC_BMC2_NOTE
  provider contract transactional_query
  as projection on ZR_BMC2_NOTE
{
  key NoteUuid,
      Title,
      Status,
      CreatedBy,
      CreatedAt,
      LastChangedAt,
      LocalLastChanged
}
