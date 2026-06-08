CLASS zcl_cp03_19 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

  PRIVATE SECTION.
ENDCLASS.


CLASS zcl_cp03_19 IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    " ----------------------------------------------------------
    " 1. Crear instancia de ZCL_FLIGHT_MANAGER_19
    " ----------------------------------------------------------
    DATA lo_manager TYPE REF TO zcl_flight_manager_19.
    lo_manager = NEW zcl_flight_manager_19( ).

    " Alias para el tipo de vuelo
DATA ls_flight TYPE zcl_flight_manager_19=>ty_flight.
    DATA lt_flights TYPE zcl_flight_manager_19=>ty_flights.

    out->write( '========================================' ).
    out->write( '   CASO PRÁCTICO 3 - GESTIÓN DE VUELOS  ' ).
    out->write( '========================================' ).

    " ----------------------------------------------------------
    " 2. Añadir 5 vuelos válidos
    " ----------------------------------------------------------
    out->write( '--- Añadiendo vuelos ---' ).

    TRY.
        ls_flight = VALUE #( id_vuelo = 'LH400' aerolinea = 'LH' origen = 'FRA' destino = 'MAD' plazas = 120 precio = '850.00' ).
        lo_manager->zif_flight_manager_19~add_flight( ls_flight ).
        out->write( |Vuelo { ls_flight-id_vuelo } añadido OK| ).

        ls_flight = VALUE #( id_vuelo = 'IB374' aerolinea = 'IB' origen = 'MAD' destino = 'BCN' plazas = 80  precio = '120.00' ).
        lo_manager->zif_flight_manager_19~add_flight( ls_flight ).
        out->write( |Vuelo { ls_flight-id_vuelo } añadido OK| ).

        ls_flight = VALUE #( id_vuelo = 'LH606' aerolinea = 'LH' origen = 'FRA' destino = 'JFK' plazas = 200 precio = '980.00' ).
        lo_manager->zif_flight_manager_19~add_flight( ls_flight ).
        out->write( |Vuelo { ls_flight-id_vuelo } añadido OK| ).

        ls_flight = VALUE #( id_vuelo = 'SQ026' aerolinea = 'SQ' origen = 'SIN' destino = 'LHR' plazas = 150 precio = '1250.00' ).
        lo_manager->zif_flight_manager_19~add_flight( ls_flight ).
        out->write( |Vuelo { ls_flight-id_vuelo } añadido OK| ).

        ls_flight = VALUE #( id_vuelo = 'AA017' aerolinea = 'AA' origen = 'JFK' destino = 'LAX' plazas = 180 precio = '310.00' ).
        lo_manager->zif_flight_manager_19~add_flight( ls_flight ).
        out->write( |Vuelo { ls_flight-id_vuelo } añadido OK| ).

    CATCH zcx_flight_error_19 INTO DATA(lx_error).
        out->write( |ERROR al añadir vuelo: { lx_error->mv_mensaje }| ).
    ENDTRY.

    " ----------------------------------------------------------
    " 3. Intentar añadir vuelo con precio negativo
    " ----------------------------------------------------------
    out->write( ' ' ).
    out->write( '--- Test: precio negativo ---' ).

    TRY.
        ls_flight = VALUE #( id_vuelo = 'VY999' aerolinea = 'VY' origen = 'BCN' destino = 'CDG' plazas = 50 precio = '-100.00' ).
        lo_manager->zif_flight_manager_19~add_flight( ls_flight ).
    CATCH zcx_flight_error_19 INTO DATA(lx_precio).
        out->write( |EXCEPCIÓN capturada: { lx_precio->mv_mensaje }| ).
    ENDTRY.

    " ----------------------------------------------------------
    " 4. Intentar añadir vuelo duplicado
    " ----------------------------------------------------------
    out->write( ' ' ).
    out->write( '--- Test: vuelo duplicado ---' ).

    TRY.
        ls_flight = VALUE #( id_vuelo = 'LH400' aerolinea = 'LH' origen = 'FRA' destino = 'MAD' plazas = 120 precio = '850.00' ).
        lo_manager->zif_flight_manager_19~add_flight( ls_flight ).
    CATCH zcx_flight_error_19 INTO DATA(lx_dup).
        out->write( |EXCEPCIÓN capturada: { lx_dup->mv_mensaje }| ).
    ENDTRY.

    " ----------------------------------------------------------
    " 5. Mostrar vuelos de aerolínea LH
    " ----------------------------------------------------------
    out->write( ' ' ).
    out->write( '--- Vuelos de aerolínea LH ---' ).

    lt_flights = lo_manager->zif_flight_manager_19~get_flights_by_airline( 'LH' ).

    IF lt_flights IS INITIAL.
      out->write( 'No se encontraron vuelos para LH' ).
    ELSE.
      LOOP AT lt_flights INTO ls_flight.
        out->write( |{ ls_flight-id_vuelo } \| { ls_flight-origen } -> { ls_flight-destino } \| { ls_flight-precio } €| ).
      ENDLOOP.
    ENDIF.

    " ----------------------------------------------------------
    " 6. Mostrar el vuelo más barato
    " ----------------------------------------------------------
    out->write( ' ' ).
    out->write( '--- Vuelo más barato ---' ).

    TRY.
        DATA(ls_cheapest) = lo_manager->zif_flight_manager_19~get_cheapest_flight( ).
        out->write( |{ ls_cheapest-id_vuelo } \| { ls_cheapest-aerolinea } \| { ls_cheapest-origen } -> { ls_cheapest-destino } \| { ls_cheapest-precio } €| ).
    CATCH zcx_flight_error_19 INTO DATA(lx_cheap).
        out->write( |EXCEPCIÓN: { lx_cheap->mv_mensaje }| ).
    ENDTRY.

    " ----------------------------------------------------------
    " 7. Mostrar facturación total
    " ----------------------------------------------------------
    out->write( ' ' ).
    out->write( '--- Facturación total ---' ).

    DATA(lv_total) = lo_manager->zif_flight_manager_19~get_total_revenue( ).
    out->write( |Total facturación: { lv_total } €| ).

    out->write( '========================================' ).

  ENDMETHOD.

ENDCLASS.
