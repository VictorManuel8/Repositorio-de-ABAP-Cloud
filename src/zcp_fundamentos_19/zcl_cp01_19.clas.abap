CLASS zcl_cp01_19 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_cp01_19 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
TYPES: BEGIN OF ty_flight,
             airline    TYPE c LENGTH 2,
             flight_num TYPE n LENGTH 4,
             origin     TYPE c LENGTH 3,
             dest       TYPE c LENGTH 3,
             price      TYPE p LENGTH 8 DECIMALS 2,
             free_seats TYPE i,
           END OF ty_flight.

    " --- Tabla interna y área de trabajo ---
    DATA lt_flights TYPE TABLE OF ty_flight WITH EMPTY KEY.
    DATA ls_flight  TYPE ty_flight.

    " --- Carga de datos ---
    lt_flights = VALUE #(
      ( airline = 'LH' flight_num = '0400' origin = 'FRA' dest = 'JFK' price = '899.00'  free_seats = 15 )
      ( airline = 'AA' flight_num = '0017' origin = 'JFK' dest = 'SFO' price = '450.50'  free_seats = 0  )
      ( airline = 'IB' flight_num = '3740' origin = 'MAD' dest = 'BCN' price = '120.00'  free_seats = 42 )
      ( airline = 'LH' flight_num = '0455' origin = 'FRA' dest = 'MAD' price = '310.75'  free_seats = 8  )
      ( airline = 'AA' flight_num = '0064' origin = 'SFO' dest = 'JFK' price = '510.00'  free_seats = 3  )
      ( airline = 'IB' flight_num = '3950' origin = 'BCN' dest = 'LHR' price = '275.30'  free_seats = 0  )
      ( airline = 'LH' flight_num = '2030' origin = 'MUC' dest = 'FRA' price = '95.00'   free_seats = 60 )
      ( airline = 'SQ' flight_num = '0026' origin = 'SIN' dest = 'FRA' price = '1250.00' free_seats = 5  )
    ).
    out->write( '=== TABLA DE VUELOS INICIAL ===' ).
    out->write( lt_flights ).

    " =====================================================================
    " Tarea 1.1 – Clasificación por precio
    " =====================================================================
    out->write( '=== TAREA 1.1: Clasificación por precio ===' ).

    LOOP AT lt_flights INTO ls_flight.

      DATA(lv_categoria) = COND string(
        WHEN ls_flight-price < 150    THEN 'Económico'
        WHEN ls_flight-price <= 500   THEN 'Estándar'
        WHEN ls_flight-price <= 1000  THEN 'Premium'
        ELSE                               'First Class'
      ).

      out->write( |{ ls_flight-airline }-{ ls_flight-flight_num } | &
                  |{ ls_flight-origin }->{ ls_flight-dest } | &
                  |{ ls_flight-price } € - { lv_categoria }| ).

    ENDLOOP.

" =====================================================
    " TAREA 1.2 - Filtrado con operadores lógicos
    " =====================================================
    out->write( '=== TAREA 1.2: Vuelos filtrados ===' ).

    DATA lt_filtered TYPE TABLE OF ty_flight WITH EMPTY KEY.

    LOOP AT lt_flights INTO ls_flight
      WHERE free_seats > 0
        AND ( origin = 'FRA' OR dest = 'FRA' )
        AND price <= 1000.

      APPEND ls_flight TO lt_filtered.

      out->write( |{ ls_flight-airline }-{ ls_flight-flight_num } | &
                  |{ ls_flight-origin }->{ ls_flight-dest } | &
                  |Precio: { ls_flight-price } € | &
                  |Plazas: { ls_flight-free_seats }| ).

    ENDLOOP.
" =====================================================
    " TAREA 1.3 - Transformación de cadenas
    " =====================================================
    out->write( '=== TAREA 1.3: Transformación de cadenas ===' ).

    LOOP AT lt_filtered INTO ls_flight
      WHERE ( origin = 'FRA' OR dest = 'FRA' )
        AND price <= 1000.


      DATA(lv_codigo) = |{ ls_flight-airline }-{ ls_flight-flight_num }|.


      DATA(lv_dest_lower) = to_lower( ls_flight-dest ).


      DATA(lv_longitud) = strlen( lv_codigo ).

      out->write( |{ lv_codigo } | &
                  |{ lv_dest_lower } | &
                  |{ lv_longitud }| ).

    ENDLOOP.
" =====================================================
    " TAREA 1.4 - Resumen numérico
    " =====================================================
    out->write( '=== TAREA 1.4: Resumen ===' ).

    DATA lv_max_price   TYPE p LENGTH 8 DECIMALS 2.
    DATA lv_min_price   TYPE p LENGTH 8 DECIMALS 2.
    DATA lv_total_price TYPE p LENGTH 8 DECIMALS 2.
    DATA lv_avg_price   TYPE p LENGTH 8 DECIMALS 2.
    DATA lv_total_seats TYPE i.
    DATA lv_count       TYPE i.

    LOOP AT lt_flights INTO ls_flight.
      lv_count       = lv_count + 1.
      lv_total_price = lv_total_price + ls_flight-price.
      lv_total_seats = lv_total_seats + ls_flight-free_seats.

      IF lv_count = 1.
        lv_max_price = ls_flight-price.
        lv_min_price = ls_flight-price.
      ELSE.
        IF ls_flight-price > lv_max_price.
          lv_max_price = ls_flight-price.
        ENDIF.
        IF ls_flight-price < lv_min_price.
          lv_min_price = ls_flight-price.
        ENDIF.
      ENDIF.
    ENDLOOP.


    lv_avg_price = round( val = lv_total_price / lv_count
                          dec = 2 ).

    out->write( |Precio máximo : { lv_max_price }  €| ).
    out->write( |Precio mínimo : { lv_min_price }  €| ).
    out->write( |Precio medio  : { lv_avg_price } €| ).
    out->write( |Total plazas  : { lv_total_seats }| ).

  ENDMETHOD.

ENDCLASS.
