# SAP Sales Order Management and Reporting System

A beginner-friendly SAP ABAP portfolio project demonstrating sales order reporting with Open SQL, `VBAK`, `VBAP`, internal tables, selection-screen filters, and ALV (SALV). Starter CDS view entities are also included.

## Project Overview

The report combines sales order header and item information into one ALV output. Users can filter by sales order number or sold-to party.

## Problem Statement

Sales order header and item details are stored in separate SAP tables. This project demonstrates how to retrieve related information in one report and present it in a structured, user-friendly format.

## Objectives

- Practise ABAP report development and modularization.
- Retrieve related data using an Open SQL inner join.
- Work with selection options, internal tables and work areas/types.
- Display data using SAP SALV.
- Model header and item data using ABAP CDS view entities.

## Technologies

- SAP ABAP (ABAP 7.40+ syntax used in the report)
- Open SQL
- ABAP Dictionary data types
- Internal Tables and structured types
- SAP SD tables: `VBAK`, `VBAP`
- `CL_SALV_TABLE` (SALV ALV)
- ABAP CDS view entities (release-dependent)

## Features

1. Sales order header information.
2. Sales order item information.
3. Filter by sales order number (`VBELN`).
4. Filter by sold-to party/customer (`KUNNR`).
5. Material number and item description.
6. Creation date and sales document type.
7. Item net value and document currency.
8. ALV output with standard SALV functions.
9. Input validation requiring at least one filter.
10. Modular forms for data retrieval and display.

## Repository Structure

```text
SAP-Sales-Order-Management/
├── README.md
├── LICENSE
├── src/
│   └── ZSALES_ORDER_REPORT.abap
├── cds/
│   ├── ZI_SalesOrder.ddls.asddls
│   └── ZI_SalesOrderItem.ddls.asddls
├── documentation/
│   ├── Project_Overview.md
│   ├── Technical_Documentation.md
│   └── Installation_Guide.md
└── screenshots/
    └── .gitkeep
```

## Database Tables

| Table | Description |
|---|---|
| `VBAK` | Sales document header |
| `VBAP` | Sales document item |

The report joins `VBAK-VBELN` with `VBAP-VBELN`. Since the output is item-level, a sales order with multiple items appears on multiple rows.

## Installation and Execution

See [Installation Guide](documentation/Installation_Guide.md).

Quick start:

1. Create executable report `ZSALES_ORDER_REPORT` in SE38/SE80 or ADT.
2. Paste `src/ZSALES_ORDER_REPORT.abap`.
3. Activate and execute.
4. Enter a sales order range or customer range.
5. Review the ALV output.

CDS view entities are optional and require a compatible ABAP release. Activate `ZI_SalesOrder` before `ZI_SalesOrderItem`.

## Sample Output

The ALV report contains these columns:

| Sales Order | Item | Doc. Type | Created On | Sold-to Party | Material | Item Description | Order Qty | Unit | Item Net Value | Currency |
|---|---|---|---|---|---|---|---|---|---|---|
| Example only | Example only | Example only | Example only | Example only | Example only | Example only | Example only | Example only | Example only | Example only |

The sample row above is illustrative, not extracted from a live SAP system.

## Screenshots

Add your own sanitized SAP GUI/ADT screenshots to the `screenshots/` folder after executing and validating the project. No screenshots are supplied because no SAP system execution was performed while creating this repository.

## Compatibility and Limitations

- The report uses ABAP 7.40+ Open SQL host-variable syntax and `CL_SALV_TABLE`.
- CDS files use modern CDS view entity syntax; older systems may require adaptation.
- OData V4 service exposure and SAP Fiori/UI5 are planned extensions, not implemented in this repository.
- No claim is made that this code has been executed or tested in a live SAP system.
- Add appropriate authorization controls and DCL before using real business data in production.

## Future Enhancements

- Add a service definition and OData V4 service binding.
- Implement a RAP-based transactional application.
- Build a Fiori elements/UI5 user interface.
- Add value help, sorting/filtering, export and application-specific authorization.
- Add automated ABAP Unit tests where the design permits.

## License

Released under the MIT License. See [LICENSE](LICENSE).
