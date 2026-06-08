INTERFACE zif_flight_manager_19
  PUBLIC.

  TYPES: BEGIN OF ty_flight,
           id_vuelo  TYPE c LENGTH 5,
           aerolinea TYPE c LENGTH 2,
           origen    TYPE c LENGTH 3,
           destino   TYPE c LENGTH 3,
           plazas    TYPE i,
           precio    TYPE p LENGTH 8 DECIMALS 2,
         END OF ty_flight.

  TYPES ty_flights TYPE TABLE OF ty_flight WITH EMPTY KEY.

  METHODS add_flight
    IMPORTING
      is_flight TYPE ty_flight
    RAISING
      zcx_flight_error_19.

  METHODS get_flights_by_airline
    IMPORTING
      iv_airline TYPE c
    RETURNING
      VALUE(rt_flights) TYPE ty_flights.

  METHODS get_cheapest_flight
    RETURNING
      VALUE(rs_flight) TYPE ty_flight
    RAISING
      zcx_flight_error_19.

METHODS get_total_revenue
    RETURNING
      VALUE(rv_revenue) TYPE decfloat34.

ENDINTERFACE.

