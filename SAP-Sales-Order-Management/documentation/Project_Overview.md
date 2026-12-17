# Project Overview

## SAP Sales Order Management and Reporting System

A fresher-level ABAP portfolio project that reads sales order header and item data from the standard SAP SD tables `VBAK` and `VBAP`, filters the data by sales order/customer, and displays the result in an ALV grid.

## Problem statement

Sales order information is stored across header and item tables. A user may need a single report that displays important header and item fields together and allows filtering without manually checking the tables separately.

## Objectives

- Practise Open SQL and an inner join.
- Work with selection-screen ranges.
- Store query results in a typed internal table.
- Display results using SAP SALV.
- Provide starter CDS view entities for header and item data.

## Implemented scope

- ABAP executable report: `ZSALES_ORDER_REPORT`
- Sales order header/item join: `VBAK` + `VBAP`
- Filters: sales document (`VBELN`) and sold-to party (`KUNNR`)
- Output: ALV with standard SALV functions
- CDS view entities: `ZI_SalesOrder` and `ZI_SalesOrderItem`

OData V4 service exposure and a Fiori/UI5 application are not included in this initial version. They are possible future extensions and require the appropriate SAP release, service definition/binding configuration, and development tools.
