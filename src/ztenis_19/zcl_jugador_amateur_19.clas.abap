CLASS zcl_jugador_amateur_19 DEFINITION
  PUBLIC
  INHERITING FROM zcl_jugador_base_19
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
      METHODS:
        constructor
            IMPORTING
                iv_nombre TYPE string
                iv_pais TYPE string
                iv_club TYPE string,

        zif_puntuable_19~calcular_puntos
            REDEFINITION,

        zif_puntuable_19~get_resumen
            REDEFINITION,
        registrar_victoria
            REDEFINITION.

  PRIVATE SECTION.
    DATA mv_club TYPE string.
    CONSTANTS mc_puntos_victoria TYPE i VALUE 50.

ENDCLASS.



CLASS zcl_jugador_amateur_19 IMPLEMENTATION.

    METHOD constructor.
        super->constructor(
            iv_nombre = iv_nombre
            iv_pais = iv_pais
        ).
        mv_club = iv_club.
    ENDMETHOD.

    METHOD zif_puntuable_19~calcular_puntos.
        DATA lv_bonus  TYPE i.
        IF mv_victorias >= 3.
        lv_bonus = 20.
        ENDIF.
        rv_puntos = ( mv_victorias * mc_puntos_victoria ) + lv_bonus.
    ENDMETHOD.

    METHOD zif_puntuable_19~get_resumen.
    rv_texto = |AMATEUR { mv_nombre } ({ mv_club }) | &&
               |V:{ mv_victorias } D:{ mv_derrotas }| &&
               |Puntos:{ zif_puntuable_19~calcular_puntos(  ) }|.
    ENDMETHOD.
    METHOD registrar_victoria.

  IF iv_sets_ganados < 0 OR iv_sets_perdidos < 0.
    RAISE EXCEPTION TYPE zcx_tenis_error_19
      EXPORTING iv_mensaje = |Sets inválidos para { mv_nombre }|.
  ENDIF.
  mv_victorias     = mv_victorias + 1.
  mv_sets_ganados  = mv_sets_ganados  + iv_sets_ganados.
  mv_sets_perdidos = mv_sets_perdidos + iv_sets_perdidos.
ENDMETHOD.
ENDCLASS.
