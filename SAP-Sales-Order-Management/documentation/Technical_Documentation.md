# Technical Documentation

## Architecture

```text
Selection Screen
      |
      v
ZSALES_ORDER_REPORT
      |
      v
Open SQL INNER JOIN
  VBAK (header) + VBAP (items)
      |
      v
GT_SALES_ORDERS (typed internal table)
      |
      v
CL_SALV_TABLE (ALV output)
```

CDS data model:

```text
ZI_SalesOrder       -> VBAK
ZI_SalesOrderItem   -> VBAP
ZI_SalesOrderItem._SalesOrder -> ZI_SalesOrder
```

## Database tables and fields

| Table | Purpose | Fields used |
|---|---|---|
| VBAK | Sales document header | VBELN, AUART, ERDAT, KUNNR, WAERK, NETWR |
| VBAP | Sales document item | VBELN, POSNR, MATNR, ARKTX, KWMENG, VRKME, NETWR |

`VBAK-VBELN` is joined to `VBAP-VBELN`. The report shows one output row per sales order item. Header-level values repeat for each item belonging to the same sales order.

## ABAP report flow

1. The selection screen accepts ranges for sales document and sold-to party.
2. `AT SELECTION-SCREEN` requires at least one filter.
3. `GET_SALES_ORDERS` executes an Open SQL inner join.
4. Results are stored in `GT_SALES_ORDERS`.
5. `DISPLAY_ALV` creates a SALV table, optimizes column widths, enables standard functions and displays the result.

## CDS view notes

- `ZI_SalesOrder` is a view entity over `VBAK`.
- `ZI_SalesOrderItem` is a view entity over `VBAP`.
- The item view defines an association to the header view entity using the sales document key.
- `@AccessControl.authorizationCheck: #NOT_REQUIRED` is used to keep this learning example straightforward. It is not a production authorization design. For productive use, implement and test suitable DCL access controls and business authorization checks.
- These sources use modern ABAP CDS view entity syntax. Older SAP releases may require classic CDS view syntax and different activation steps.

## Data and authorization considerations

- Use only an authorized SAP development/training system.
- Sales order data may contain commercially sensitive information. Do not publish real customer data or screenshots containing personal/business-sensitive details.
- The report intentionally requires at least one filter to reduce the risk of an unrestricted table read.
- The example does not implement application-specific authorization checks. Add them before productive use.
