# Installation Guide

## Prerequisites

- Access to an SAP development or training system with Sales and Distribution (SD) sample data.
- ABAP language version/release supporting the syntax used in the report (ABAP 7.40+ for the Open SQL host-variable syntax; SALV availability required).
- For CDS files, an SAP release supporting CDS view entities. If your system does not support `DEFINE VIEW ENTITY`, adapt to the CDS syntax supported by that release.
- ADT (ABAP Development Tools in Eclipse) is recommended for CDS development.

## A. Create and run the ABAP report

1. Log in to the SAP system.
2. Open transaction `SE38` or `SE80` (or use ADT).
3. Create executable program `ZSALES_ORDER_REPORT`.
4. Copy the content of `src/ZSALES_ORDER_REPORT.abap` into the editor.
5. Save and activate the report.
6. Execute it.
7. Enter at least one Sales Order range (`S_VBELN`) or Customer range (`S_KUNNR`).
8. Execute and review the ALV output.

If your system reports a syntax issue, check its ABAP release and the supported Open SQL syntax. Do not change standard SAP tables.

## B. Create CDS view entities in ADT

Create these objects in dependency order:

1. In an ABAP package, choose **New > Other ABAP Repository Object > Data Definition**.
2. Create `ZI_SalesOrder` and paste `cds/ZI_SalesOrder.ddls.asddls`.
3. Activate `ZI_SalesOrder`.
4. Create `ZI_SalesOrderItem` and paste `cds/ZI_SalesOrderItem.ddls.asddls`.
5. Activate `ZI_SalesOrderItem`.
6. Use ADT's data preview to inspect the results, if available.

The exact wizard labels may differ by ADT/Eclipse version. The package must be assigned to a suitable transport/request according to your system rules.

## C. OData V4 and Fiori extension (not implemented)

To expose the CDS entities through OData V4, a compatible ABAP platform and service-binding support are required. A typical modern RAP-style extension involves:

1. Create a service definition exposing the CDS entities.
2. Create an OData V4 service binding in ADT.
3. Activate and publish the binding (where supported).
4. Test the service using the service-binding preview or an authorized client.
5. Build a Fiori elements/UI5 application against the published service.

This repository does not contain a service definition, service binding, RAP behavior definition, or UI5 application. Do not describe these as completed features until implemented and tested in your own system.

## D. Screenshots

Capture your own screenshots after running the report in your SAP system. Add sanitized images to `screenshots/`. Remove customer names, account details, system IDs, and confidential business data before publishing.
