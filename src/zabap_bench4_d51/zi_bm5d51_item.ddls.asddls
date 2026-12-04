@EndUserText.label: 'Benchmark5 D51: item'
@AccessControl.authorizationCheck: #NOT_REQUIRED
define view entity ZI_BM5D51_Item
  as select from zbm5d51_itm

  association [0..1] to I_UnitOfMeasure as _Unit     on $projection.Unit         = _Unit.UnitOfMeasure
  association [0..1] to I_Currency      as _Currency on $projection.CurrencyCode = _Currency.Currency

{
  key item_uuid             as ItemUuid,
      order_uuid            as OrderUuid,
      item_no               as ItemNo,
      product               as Product,
      @Semantics.quantity.unitOfMeasure: 'Unit'
      quantity              as Quantity,
      @Semantics.unitOfMeasure: true
      unit                  as Unit,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      net_price             as NetPrice,
      @Semantics.currencyCode: true
      currency_code         as CurrencyCode,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt,

      /* Associations */
      _Unit,
      _Currency
}
