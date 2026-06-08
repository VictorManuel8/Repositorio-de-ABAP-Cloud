CLASS zcl_ejercicio_loop_vmsr DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.





CLASS zcl_ejercicio_loop_vmsr IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.

    DATA lt_vuelos TYPE TABLE OF /dmo/flight.
    DATA ls_vuelos TYPE /dmo/flight. "calcularme el total del precio de los vuelos, sin tener en cuenta la moneda recuperéis todos los datos y lo hagáis con LOOP.
    DATA lv_total TYPE /dmo/flight-price.
    SELECT  FROM /dmo/flight
        FIELDS *
        WHERE carrier_id = 'LC'
        INTO TABLE @lt_vuelos.
    IF sy-subrc = 0.
        LOOP AT lt_vuelos INTO ls_vuelos.
            lv_total = lv_total + ls_vuelos-price.
        ENDLOOP.

        out->write( | La suma de todos los vuelos { lv_total } | ).
        ELSE.
        out->write( 'No existen vuelos' ).
    ENDIF.
ENDMETHOD.

ENDCLASS.
