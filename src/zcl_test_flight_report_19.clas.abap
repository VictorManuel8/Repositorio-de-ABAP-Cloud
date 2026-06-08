CLASS zcl_test_flight_report_19 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_test_flight_report_19 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
" -------------------------------------------------------
    " Tipo local para mapear la CDS
    " -------------------------------------------------------
    TYPES:
      BEGIN OF ty_flight_report,
        carrier_id          TYPE /dmo/carrier_id,
        carrier_name        TYPE /dmo/carrier_name,
        connection_id       TYPE /dmo/connection_id,
        flight_date         TYPE /dmo/flight_date,
        airport_from        TYPE /dmo/airport_from_id,
        airport_to          TYPE /dmo/airport_to_id,
        departure_time      TYPE /dmo/flight_departure_time,
        arrival_time        TYPE /dmo/flight_arrival_time,
        price               TYPE /dmo/flight_price,
        currency_code       TYPE /dmo/currency_code,
        price_with_discount TYPE p LENGTH 10 DECIMALS 2,
        discount_amount     TYPE p LENGTH 10 DECIMALS 2,
        route_description   TYPE string,
        price_category      TYPE string,
      END OF ty_flight_report.

    DATA: lt_flights TYPE TABLE OF ty_flight_report.

    " -------------------------------------------------------
    " Lectura de la CDS con ORDER BY
    " -------------------------------------------------------
    SELECT CarrierId,
           CarrierName   AS carrier_name,
           ConnectionId,
           FlightDate,
           AirportFrom,
           AirportTo,
           DepartureTime,
           ArrivalTime,
           Price,
           CurrencyCode,
           PriceWithDiscount,
           DiscountAmount,
           RouteDescription,
           PriceCategory
    FROM zcds_flight_report_19
    ORDER BY CarrierId, ConnectionId, FlightDate
    INTO TABLE @lt_flights.

    IF sy-subrc <> 0 OR lt_flights IS INITIAL.
      out->write( 'No se encontraron datos en la CDS.' ).
      RETURN.
    ENDIF.

    " -------------------------------------------------------
    " Mostrar resultados por consola
    " -------------------------------------------------------
    out->write( |{ 'Aerolínea'(001)      WIDTH = 10 }| &
                |{ 'Nombre'(002)         WIDTH = 20 }| &
                |{ 'Conexión'(003)       WIDTH = 10 }| &
                |{ 'Fecha'(004)          WIDTH = 12 }| &
                |{ 'Trayecto'(005)       WIDTH = 14 }| &
                |{ 'Precio'(006)         WIDTH = 10 }| &
                |{ 'Con dto.'(007)       WIDTH = 10 }| &
                |{ 'Categoría'(008)      WIDTH = 10 }| ).

    out->write( repeat( val = '-' occ = 96 ) ).

    LOOP AT lt_flights INTO DATA(ls_flight).
      out->write(
        |{ ls_flight-carrier_id          WIDTH = 10 }| &
        |{ ls_flight-carrier_name        WIDTH = 20 }| &
        |{ ls_flight-connection_id       WIDTH = 10 }| &
        |{ ls_flight-flight_date         WIDTH = 12 }| &
        |{ ls_flight-route_description   WIDTH = 14 }| &
        |{ ls_flight-price               WIDTH = 10 }| &
        |{ ls_flight-price_with_discount WIDTH = 10 }| &
        |{ ls_flight-price_category      WIDTH = 10 }|
      ).
    ENDLOOP.

    out->write( |{ lines( lt_flights ) } vuelos encontrados.| ).

  ENDMETHOD.

ENDCLASS.



