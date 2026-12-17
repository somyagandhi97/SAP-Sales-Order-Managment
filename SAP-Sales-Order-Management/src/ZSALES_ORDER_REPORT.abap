*&---------------------------------------------------------------------*
*& Report ZSALES_ORDER_REPORT
*&---------------------------------------------------------------------*
*& Purpose:
*&   Display sales order header and item information from VBAK and VBAP.
*&   The report uses Open SQL, an internal table, selection ranges and
*&   SAP SALV (Simple ALV) for output.
*&
*& Compatibility:
*&   ABAP 7.40+ syntax (host variables with @ and inline SQL conventions).
*&   Designed for an SAP system containing the standard SD tables VBAK/VBAP.
*&---------------------------------------------------------------------*
REPORT zsales_order_report.

TYPES:
  BEGIN OF ty_sales_order,
    vbeln TYPE vbak-vbeln,   "Sales document
    posnr TYPE vbap-posnr,   "Sales document item
    auart TYPE vbak-auart,   "Sales document type
    erdat TYPE vbak-erdat,   "Created on
    kunnr TYPE vbak-kunnr,   "Sold-to party
    matnr TYPE vbap-matnr,   "Material
    arktx TYPE vbap-arktx,   "Short text for sales order item
    kwmeng TYPE vbap-kwmeng, "Cumulative order quantity in sales units
    vrkme TYPE vbap-vrkme,   "Sales unit
    netwr TYPE vbap-netwr,   "Net value of item
    waerk TYPE vbak-waerk,   "SD document currency
  END OF ty_sales_order.

DATA:
  gt_sales_orders TYPE STANDARD TABLE OF ty_sales_order WITH EMPTY KEY,
  go_alv          TYPE REF TO cl_salv_table.

SELECT-OPTIONS:
  s_vbeln FOR vbak-vbeln,
  s_kunnr FOR vbak-kunnr.

*---------------------------------------------------------------------*
* Validate selection to avoid an unrestricted read of sales order data.
*---------------------------------------------------------------------*
AT SELECTION-SCREEN.
  IF s_vbeln[] IS INITIAL AND s_kunnr[] IS INITIAL.
    MESSAGE 'Enter a Sales Order number or Customer number.' TYPE 'E'.
  ENDIF.

START-OF-SELECTION.
  PERFORM get_sales_orders.

  IF gt_sales_orders IS INITIAL.
    MESSAGE 'No sales order items found for the selected criteria.' TYPE 'S'
      DISPLAY LIKE 'I'.
    RETURN.
  ENDIF.

  PERFORM display_alv.

*&---------------------------------------------------------------------*
*& Form GET_SALES_ORDERS
*&---------------------------------------------------------------------*
FORM get_sales_orders.
  CLEAR gt_sales_orders.

  SELECT
    h~vbeln,
    i~posnr,
    h~auart,
    h~erdat,
    h~kunnr,
    i~matnr,
    i~arktx,
    i~kwmeng,
    i~vrkme,
    i~netwr,
    h~waerk
    FROM vbak AS h
    INNER JOIN vbap AS i
      ON i~vbeln = h~vbeln
    WHERE h~vbeln IN @s_vbeln
      AND h~kunnr IN @s_kunnr
    ORDER BY h~vbeln, i~posnr
    INTO TABLE @gt_sales_orders.

ENDFORM.

*&---------------------------------------------------------------------*
*& Form DISPLAY_ALV
*&---------------------------------------------------------------------*
FORM display_alv.
  TRY.
      cl_salv_table=>factory(
        IMPORTING
          r_salv_table = go_alv
        CHANGING
          t_table      = gt_sales_orders ).

      go_alv->get_columns( )->set_optimize( abap_true ).
      go_alv->get_functions( )->set_all( abap_true ).
      go_alv->display( ).

    CATCH cx_salv_msg INTO DATA(lx_salv).
      MESSAGE lx_salv->get_text( ) TYPE 'E'.
  ENDTRY.
ENDFORM.
