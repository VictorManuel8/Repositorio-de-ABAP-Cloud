CLASS zcl_19_connections DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
*  METHODS get_connections
*      IMPORTING
*        i_departure         TYPE /dmo/airport_from_id
*      RETURNING
*        VALUE(r_connections) TYPE zcert_connections.
TYPES: BEGIN OF ty_connection,
             carrier_id      TYPE /dmo/carrier_id,
             airport_from_id TYPE /dmo/airport_from_id,
             airport_to_id   TYPE /dmo/airport_to_id,
             airport_via_id  TYPE /dmo/airport_from_id,
           END OF ty_connection,
           zcert_connections TYPE STANDARD TABLE OF ty_connection WITH EMPTY KEY.

    METHODS get_connections
      IMPORTING
        i_departure         TYPE /dmo/airport_from_id
      RETURNING
        VALUE(r_connections) TYPE zcert_connections.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_19_connections IMPLEMENTATION.
METHOD get_connections.

    " 1. Obtener vuelos directos
*    SELECT FROM /dmo/connection
*      FIELDS carrier_id,
*             airport_from_id,
*             airport_to_id,
*             '-' AS airport_via_id
*      WHERE airport_from_id = @i_departure
*      INTO CORRESPONDING FIELDS OF TABLE @r_connections.


    " 1. Conexiones directas
    SELECT FROM /dmo/connection
      FIELDS carrier_id,
             airport_from_id,
             airport_to_id,
             '-' AS airport_via_id
      WHERE airport_from_id = @i_departure
      INTO TABLE @r_connections.

    " 2. Conexiones con escala
    SELECT FROM /dmo/connection AS c1
      INNER JOIN /dmo/connection AS c2
        ON c1~airport_to_id = c2~airport_from_id
      FIELDS c1~carrier_id,
             c1~airport_from_id,
             c2~airport_to_id,
             c1~airport_to_id AS airport_via_id
      WHERE c1~airport_from_id = @i_departure
      APPENDING TABLE @r_connections.

  ENDMETHOD.


*

ENDCLASS.
