CLASS zcl_match_tinder_19 DEFINITION
  PUBLIC
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

    DATA usuario1    TYPE string.
    DATA usuario2    TYPE string.
    DATA fecha_match TYPE d.

    CONSTANTS max_matches TYPE i VALUE 999.


    METHODS constructor
      IMPORTING
        iv_usuario1       TYPE string
        iv_usuario2       TYPE string
        iv_fecha          TYPE d
        iv_compatibilidad TYPE i.

    METHODS es_super_match
      RETURNING VALUE(rv_resultado) TYPE abap_bool.

    METHODS describir_match
      RETURNING VALUE(rv_descripcion) TYPE string.

  PROTECTED SECTION.

  PRIVATE SECTION.
    DATA compatibilidad TYPE i.

ENDCLASS.


CLASS zcl_match_tinder_19 IMPLEMENTATION.

  METHOD constructor.
    me->usuario1       = iv_usuario1.
    me->usuario2       = iv_usuario2.
    me->fecha_match    = iv_fecha.
    me->compatibilidad = iv_compatibilidad.
  ENDMETHOD.

  METHOD es_super_match.
    rv_resultado = COND #( WHEN me->compatibilidad > 80
                           THEN abap_true
                           ELSE abap_false ).
  ENDMETHOD.

  METHOD describir_match.
    rv_descripcion = |Match entre { me->usuario1 } y { me->usuario2 } | &&
                     |el { me->fecha_match DATE = USER } — | &&
                     |Compatibilidad: { me->compatibilidad }%|.
  ENDMETHOD.

  METHOD if_oo_adt_classrun~main.
    DATA(lo_match) = NEW zcl_match_tinder_19(
      iv_usuario1       = 'Neo'
      iv_usuario2       = 'Trinity'
      iv_fecha          = cl_abap_context_info=>get_system_date( )
      iv_compatibilidad = 95
    ).

    out->write( lo_match->describir_match( ) ).
    out->write( |¿Es super match?: { lo_match->es_super_match( ) }| ).
  ENDMETHOD.

ENDCLASS.
