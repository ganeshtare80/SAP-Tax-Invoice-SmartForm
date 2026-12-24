*&---------------------------------------------------------------------*
*& Report ZGT_SMARTFORM_DRV_INVOICE
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT ZGT_SMARTFORM_DRV_INVOICE.

DATA : fm_name TYPE RS38L_FNAM.

SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME.
  PARAMETERS : p_vbeln TYPE vbak-vbeln.
SELECTION-SCREEN END OF BLOCK b1.

CALL FUNCTION 'SSF_FUNCTION_MODULE_NAME'
  EXPORTING
    formname                 = 'ZGT_TAX_INVOICE'          " Form name
*   variant                  = space
*   direct_call              = space
  IMPORTING
    fm_name                  = fm_name
  EXCEPTIONS
    no_form                  = 1
    no_function_module       = 2
    others                   = 3.

IF SY-SUBRC <> 0.
  MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
    WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
ENDIF.

CALL FUNCTION fm_name  "'/1BCDWB/SF00000265'
  EXPORTING
    i_vbeln                 = p_vbeln
  EXCEPTIONS
    formatting_error        = 1
    internal_error          = 2
    send_error              = 3
    user_canceled           = 4
    others                  = 5.

IF SY-SUBRC <> 0.
  MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
    WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
ENDIF.
