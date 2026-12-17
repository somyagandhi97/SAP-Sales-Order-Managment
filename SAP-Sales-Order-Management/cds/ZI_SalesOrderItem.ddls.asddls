@EndUserText.label: 'Sales Order Item'
@AccessControl.authorizationCheck: #NOT_REQUIRED
define view entity ZI_SalesOrderItem
  as select from vbap
  association [1..1] to ZI_SalesOrder as _SalesOrder
    on $projection.SalesOrder = _SalesOrder.SalesOrder
{
  key vbeln as SalesOrder,
  key posnr as SalesOrderItem,
      matnr as Material,
      arktx as ItemDescription,
      kwmeng as OrderQuantity,
      vrkme as SalesUnit,
      netwr as NetValue,
      _SalesOrder
}
