CLASS lhc_zr_profesional_19 DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS:
      get_global_authorizations FOR GLOBAL AUTHORIZATION
        IMPORTING
        REQUEST requested_authorizations FOR ZrProfesional19
        RESULT result,
      subir_salario FOR MODIFY
        IMPORTING keys FOR ACTION ZrProfesional19~subir_salario RESULT result.
ENDCLASS.

CLASS lhc_zr_profesional_19 IMPLEMENTATION.
  METHOD get_global_authorizations.
  ENDMETHOD.
  METHOD subir_salario.
    " 1. Leemos los datos actuales de las filas seleccionadas (keys trae los IDs)
    READ ENTITIES OF zr_profesional_19 IN LOCAL MODE
      ENTITY ZrProfesional19
        FIELDS ( Salario ) WITH CORRESPONDING #( keys )
      RESULT DATA(lt_profesionales).

    " 2. Aplicamos el incremento del 10% y actualizamos
    MODIFY ENTITIES OF zr_profesional_19 IN LOCAL MODE
      ENTITY ZrProfesional19
        UPDATE FIELDS ( Salario )
        WITH VALUE #( FOR prof IN lt_profesionales (
                           %tky    = prof-%tky
*                           Salario = prof-Salario * '1.10' ) )
                            Salario = 0 ) )
    REPORTED DATA(lt_reported)
    FAILED DATA(lt_failed).

*    " 3. Leemos el resultado final para que la pantalla se refresque
*    READ ENTITIES OF zr_profesional_19 IN LOCAL MODE
*      ENTITY ZrProfesional19 ALL FIELDS WITH CORRESPONDING #( keys )
*      RESULT DATA(lt_resultado).

    " Pasamos el resultado de vuelta al parámetro 'result'
    result = VALUE #( FOR res IN lt_profesionales ( %tky = res-%tky %param = res ) ).
  ENDMETHOD.

ENDCLASS.
