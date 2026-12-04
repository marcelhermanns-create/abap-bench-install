@EndUserText.label: 'Benchmark5 D51: order'
@AccessControl.authorizationCheck: #NOT_REQUIRED
define root view entity ZR_BM5D51_Order
  as select from ZI_BM5D51_Order

  composition [0..*] of ZR_BM5D51_Item as _Item

{
  key OrderUuid,
      OrderId,
      Customer,
      Country,
      CurrencyCode,
      TotalAmount,
      OrderDate,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      LocalLastChangedAt,

      /* Associations */
      _Item,
      _Customer,
      _Country,
      _Currency
}
