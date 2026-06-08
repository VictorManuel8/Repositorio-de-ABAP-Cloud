CLASS zcl_flight_manager_19 DEFINITION
  PUBLIC FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES zif_flight_manager_19.

    TYPES ty_flight  TYPE zif_flight_manager_19=>ty_flight.
    TYPES ty_flights TYPE zif_flight_manager_19=>ty_flights.

    METHODS constructor
      IMPORTING
        it_flights TYPE zif_flight_manager_19=>ty_flights OPTIONAL.

  PRIVATE SECTION.
    DATA mt_flights TYPE zif_flight_manager_19=>ty_flights.

ENDCLASS.

CLASS zcl_flight_manager_19 IMPLEMENTATION.

  METHOD constructor.
    IF it_flights IS NOT INITIAL.
      mt_flights = it_flights.
    ENDIF.
  ENDMETHOD.

  METHOD zif_flight_manager_19~add_flight.

    " Validar precio positivo
    IF is_flight-precio <= 0.
      RAISE EXCEPTION NEW zcx_flight_error_19(
        iv_mensaje = |Precio inválido: { is_flight-precio }. Debe ser positivo.|
      ).
    ENDIF.

    " Validar duplicado por id_vuelo
    READ TABLE mt_flights
      WITH KEY id_vuelo = is_flight-id_vuelo
      TRANSPORTING NO FIELDS.

    IF sy-subrc = 0.
      RAISE EXCEPTION NEW zcx_flight_error_19(
        iv_mensaje = |Vuelo duplicado: { is_flight-id_vuelo } ya existe.|
      ).
    ENDIF.

    APPEND is_flight TO mt_flights.

  ENDMETHOD.

  METHOD zif_flight_manager_19~get_flights_by_airline.

    rt_flights = VALUE #( FOR ls_flight IN mt_flights
                          WHERE ( aerolinea = iv_airline )
                          ( ls_flight ) ).

  ENDMETHOD.

  METHOD zif_flight_manager_19~get_cheapest_flight.

    IF mt_flights IS INITIAL.
      RAISE EXCEPTION NEW zcx_flight_error_19(
        iv_mensaje = 'No hay vuelos registrados.'
      ).
    ENDIF.

    rs_flight = REDUCE #(
      INIT ls_min  = mt_flights[ 1 ]
      FOR  ls_curr IN mt_flights
      NEXT ls_min  = COND #(
        WHEN ls_curr-precio < ls_min-precio
        THEN ls_curr
        ELSE ls_min
      )
    ).

  ENDMETHOD.

METHOD zif_flight_manager_19~get_total_revenue.

    DATA lv_total TYPE decfloat34.

    LOOP AT mt_flights INTO DATA(ls_flight).
      lv_total = lv_total + ls_flight-precio.
    ENDLOOP.

    rv_revenue = lv_total.

  ENDMETHOD.

ENDCLASS.
