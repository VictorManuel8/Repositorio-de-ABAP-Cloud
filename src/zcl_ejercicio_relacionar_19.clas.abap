CLASS zcl_ejercicio_relacionar_19 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_EJERCICIO_RELACIONAR_19 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  "Ejercicio de reservas y agencias.
  "La tabla princial es la tabla de reservas Booking.

    TYPES: BEGIN OF ty_reservas,
           name TYPE /dmo/agency_name,
           connection_id TYPE /dmo/booking-connection_id,
           flight_date TYPE /dmo/booking-flight_date,
           flight_price TYPE /dmo/flight_price,
           END OF ty_reservas.

    DATA ls_reservas TYPE ty_reservas.
    DATA lt_reservas TYPE TABLE OF ty_reservas.

    SELECT travel_id,
           connection_id,
           flight_date,
           flight_price
         FROM /dmo/booking INTO TABLE @DATA(lt_booking) UP TO 20 ROWS.
         IF sy-subrc = 0.
            out->write( lt_booking ).
         ENDIF.

         "Seleccion de viajes.
    SELECT travel_id, agency_id FROM /dmo/travel
            INTO TABLE @DATA(lt_travel).
            IF sy-subrc = 0.
            ENDIF.

         "Seleccion de agencias.
       SELECT agency_id, name FROM /dmo/agency
            INTO TABLE @DATA(lt_agency).
            IF sy-subrc = 0.
            ENDIF.

       "Buscamos en toda la tabla de las reservas.
       LOOP AT lt_booking INTO DATA(ls_booking).

       "Buscamos en la tabla de viajes para encontrar la ID de la agencia.
       READ TABLE lt_travel INTO DATA(ls_travel)
          WITH KEY travel_id = ls_booking-travel_id.

       "Es otra opcion al READ.
*       TRY.
*       DATA(ls_travel) = lt_travel[ travel_id = ls_booking-travel_id ].
*       CATCH cx_sy_itab_line_not_found. "Si no encuentra no hace nada.
*       ENDTRY.

          IF sy-subrc = 0.



       "Buscamos en la tabla de agencia para encontrar el nombre.
            READ TABLE lt_agency INTO DATA(ls_agency)
                WITH KEY agency_id = ls_travel-agency_id.

       "Asignamos los valores a la estructura del informe.
            ls_reservas-connection_id = ls_booking-connection_id.
            ls_reservas-flight_date = ls_booking-flight_date.
            ls_reservas-flight_price = ls_booking-flight_price.
            ls_reservas-name = ls_agency-name.
            APPEND ls_reservas TO lt_reservas.

          ENDIF.
       ENDLOOP.

       out->write( lt_reservas ).


*  Version Pro de nuestra relacion de tablas.
*    SELECT
*            connection_id,
*            flight_date,
*            Flight_price,
*            name

*            FROM /dmo/booking AS b La funcion AS sirve para renombrar nuestro elemento de la tabla.
*                 JOIN /dmo/travel AS t
*                   on b~travel_id = t~travel_id
*                 JOIN /dmo/agency AS a
*                    on t~agency = a~agency_id
*            WHERE b~travel_id = t~travel_id
*                    AND t~agency = a~agency_id
*            INTO TABLE @DATA(lt_reservas)
*                UP TO 10 ROWS.


  ENDMETHOD.
ENDCLASS.
