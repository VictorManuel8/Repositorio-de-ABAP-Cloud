CLASS zcl_relacionar_tablas_19 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_RELACIONAR_TABLAS_19 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

   "Relacionar tablas.

   "Nos piden un informe de las aerolineas donde incluya el nombre, la fecha del vuelo y el precio.

    " Este tipo es la estructura final
    " La que quiero para el informe
    TYPES: BEGIN OF ty_vuelos,
             include TYPE /dmo/flight, " Todos los campos de la /dmo/flight
             name    TYPE /dmo/carrier_name, " El nombre de la aerolinea
             conection_id TYPE /dmo/flight-connection_id,
             flight_date TYPE /dmo/flight-flight_date,
             price    TYPE /dmo/flight-price,
           END OF ty_vuelos.

    " Declaraciones para el informe
    DATA ls_vuelos TYPE ty_vuelos.
    DATA lt_vuelos TYPE TABLE OF ty_vuelos.

    " Recupero TODOS los campos y registros
    SELECT * FROM /dmo/flight INTO TABLE @DATA(lt_flight).
    IF sy-subrc = 0.
*      out->write( lt_flight ).
    ENDIF.

    " Recupero solo ID y NAME
    SELECT carrier_id, name FROM /dmo/carrier INTO TABLE @DATA(lt_carrier).
    IF sy-subrc = 0.
*      out->write( lt_carrier ).
    ENDIF.

    " Recorro la tabla de los vuelos
    LOOP AT lt_flight INTO DATA(ls_flight).

      " Por cada vuelo busco el nombre en la tabla de aerolíneas
      READ TABLE lt_carrier INTO DATA(ls_carrier)
          WITH KEY carrier_id = ls_flight-carrier_id. " Comparo por ID
      IF sy-subrc = 0.

        " Asigno valores a la estructura del informe
        ls_vuelos = VALUE #( include = ls_flight name = ls_carrier-name ).


        " Añado la estructura a la tabla del informe
        APPEND ls_vuelos TO lt_vuelos.
      ENDIF.
    ENDLOOP.

    out->write( lt_vuelos ).





  ENDMETHOD.
ENDCLASS.
