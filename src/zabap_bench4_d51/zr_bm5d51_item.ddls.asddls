@EndUserText.label: 'Benchmark5 D51: item'
@AccessControl.authorizationCheck: #NOT_REQUIRED
define view entity ZR_BM5D51_Item
  as select from ZI_BM5D51_Item

  association to parent ZR_BM5D51_Order as _Order on $projection.OrderUuid = _Order.OrderUuid

{
  key ItemUuid,
      OrderUuid,
      ItemNo,
      Product,
      Quantity,
      Unit,
      NetPrice,
      CurrencyCode,
      LocalLastChangedAt,

      /* Associations */
      _Order,
      _Unit,
      _Currency
}
