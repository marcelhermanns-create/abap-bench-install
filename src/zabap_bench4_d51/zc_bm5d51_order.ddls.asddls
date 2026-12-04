@EndUserText.label: 'Benchmark5 D51: order'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
define root view entity ZC_BM5D51_Order
  provider contract transactional_query
  as projection on ZR_BM5D51_Order
{
  key OrderUuid,
      OrderId,

      @Consumption.valueHelpDefinition: [ { entity: { name: 'I_BusinessPartnerVH', element: 'BusinessPartner' } } ]
      @ObjectModel.text.element: [ 'CustomerName' ]
      Customer,

      @Semantics.text: true
      _Customer.BusinessPartnerName as CustomerName,

      @Consumption.valueHelpDefinition: [ { entity: { name: 'I_CountryVH', element: 'Country' } } ]
      @ObjectModel.text.element: [ 'CountryName' ]
      Country,

      @Semantics.text: true
      _Country._Text[ 1: Language = $session.system_language ].CountryName as CountryName,

      @Consumption.valueHelpDefinition: [ { entity: { name: 'I_CurrencyStdVH', element: 'Currency' } } ]
      CurrencyCode,
      TotalAmount,
      OrderDate,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      LocalLastChangedAt,

      /* Associations */
      _Item : redirected to composition child ZC_BM5D51_Item
}
