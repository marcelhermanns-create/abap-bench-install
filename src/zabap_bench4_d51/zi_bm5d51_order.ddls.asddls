@EndUserText.label: 'Benchmark5 D51: order'
@AccessControl.authorizationCheck: #NOT_REQUIRED
define view entity ZI_BM5D51_Order
  as select from zbm5d51_ord

  association [0..1] to I_BusinessPartner as _Customer on $projection.Customer     = _Customer.BusinessPartner
  association [0..1] to I_Country         as _Country  on $projection.Country      = _Country.Country
  association [0..1] to I_Currency        as _Currency on $projection.CurrencyCode = _Currency.Currency

{
  key order_uuid            as OrderUuid,
      order_id              as OrderId,
      customer              as Customer,
      country               as Country,
      @Semantics.currencyCode: true
      currency_code         as CurrencyCode,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      total_amount          as TotalAmount,
      order_date            as OrderDate,
      @Semantics.user.createdBy: true
      created_by            as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at            as CreatedAt,
      @Semantics.user.lastChangedBy: true
      last_changed_by       as LastChangedBy,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at       as LastChangedAt,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt,

      /* Associations */
      _Customer,
      _Country,
      _Currency
}
