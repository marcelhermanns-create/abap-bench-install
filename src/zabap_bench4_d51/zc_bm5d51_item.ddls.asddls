@EndUserText.label: 'Benchmark5 D51: item'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
define view entity ZC_BM5D51_Item
  provider contract transactional_query
  as projection on ZR_BM5D51_Item
{
  key ItemUuid,
      OrderUuid,
      ItemNo,
      Product,
      Quantity,

      @Consumption.valueHelpDefinition: [ { entity: { name: 'I_UnitOfMeasureStdVH', element: 'UnitOfMeasure' } } ]
      Unit,
      NetPrice,

      @Consumption.valueHelpDefinition: [ { entity: { name: 'I_CurrencyStdVH', element: 'Currency' } } ]
      CurrencyCode,
      LocalLastChangedAt,

      /* Associations */
      _Order : redirected to parent ZC_BM5D51_Order
}
