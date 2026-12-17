@EndUserText.label: 'Sales Order Header'
@AccessControl.authorizationCheck: #NOT_REQUIRED
define view entity ZI_SalesOrder
  as select from vbak
{
  key vbeln as SalesOrder,
      auart as SalesDocumentType,
      erdat as CreatedOn,
      kunnr as SoldToParty,
      waerk as DocumentCurrency,
      netwr as NetValue
}
