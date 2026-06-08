INTERFACE zif_puntuable_19
  PUBLIC .
    METHODS:
        calcular_puntos
            RETURNING VALUE(rv_puntos) TYPE i,
        get_resumen
            RETURNING VALUE(rv_texto) TYPE string.
ENDINTERFACE.
