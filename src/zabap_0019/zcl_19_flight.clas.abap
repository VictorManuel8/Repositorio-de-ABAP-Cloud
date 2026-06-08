CLASS zcl_19_flight DEFINITION
  PUBLIC

  CREATE PUBLIC.

  PUBLIC SECTION.

    DATA carrier_id    TYPE /dmo/carrier_id READ-ONLY.
    DATA connection_id TYPE /dmo/connection_id READ-ONLY.
    DATA plane_type    TYPE /dmo/plane_type_id READ-ONLY.

    METHODS constructor
      IMPORTING
        i_carrier_id    TYPE /dmo/carrier_id
        i_connection_id TYPE /dmo/connection_id
        i_plane_type    TYPE /dmo/plane_type_id
      RAISING
        zcx_c_abapd_no_connection_19.

  PROTECTED SECTION.

    DATA airport_from TYPE /dmo/airport_from_id.
    DATA airport_to   TYPE /dmo/airport_to_id.

ENDCLASS.



CLASS zcl_19_flight IMPLEMENTATION.

 METHOD constructor.

    carrier_id    = i_carrier_id.
    connection_id = i_connection_id.
    plane_type    = i_plane_type.

    SELECT SINGLE
      airport_from_id,
      airport_to_id
      FROM /dmo/connection
      WHERE carrier_id    = @i_carrier_id
        AND connection_id = @i_connection_id
      INTO (@airport_from, @airport_to).

    IF sy-subrc <> 0.
      RAISE EXCEPTION TYPE zcx_c_abapd_no_connection_19.
    ENDIF.

  ENDMETHOD.


ENDCLASS.
