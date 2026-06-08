CLASS zcl_0019_agency_model DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    METHODS get_agency
      IMPORTING
        iv_agency_id TYPE /dmo/agency_id
      EXPORTING
        es_agency    TYPE /dmo/agency
      RAISING
        zcx_0019_no_agency. " Todavía dará error hasta que crees la excepción

ENDCLASS.

CLASS zcl_0019_agency_model IMPLEMENTATION.

  METHOD get_agency.
    SELECT SINGLE FROM /dmo/agency
      FIELDS *
      WHERE agency_id = @iv_agency_id
      INTO @es_agency.

    IF sy-subrc <> 0.
      " Si el SELECT falla, lanzamos el error
      RAISE EXCEPTION TYPE zcx_0019_no_agency
        EXPORTING
          agency_id = iv_agency_id.
    ENDIF.
  ENDMETHOD.

ENDCLASS.
