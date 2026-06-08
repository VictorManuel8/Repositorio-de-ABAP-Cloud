CLASS LHC_ZR_LIB_LIBRO_19 DEFINITION INHERITING FROM CL_ABAP_BEHAVIOR_HANDLER.
  PRIVATE SECTION.
    METHODS ValidarPaginas FOR VALIDATE ON SAVE
      IMPORTING keys FOR ZrLibLibro19~ValidarPaginas.
    METHODS CalcularEstado FOR DETERMINE ON MODIFY
      IMPORTING keys FOR ZrLibLibro19~CalcularEstado.
    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR ZrLibLibro19
      RESULT result.
ENDCLASS.

CLASS LHC_ZR_LIB_LIBRO_19 IMPLEMENTATION.

  METHOD ValidarPaginas.
    READ ENTITIES OF ZR_LIB_LIBRO_19 IN LOCAL MODE
      ENTITY ZrLibLibro19
        FIELDS ( NumPaginas )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_libros)
      FAILED DATA(lt_failed).

    LOOP AT lt_libros INTO DATA(ls_libro).
      IF ls_libro-NumPaginas < 10.
        APPEND VALUE #( %tky = ls_libro-%tky )
          TO failed-ZrLibLibro19.
        APPEND VALUE #(
          %tky = ls_libro-%tky
          %msg = new_message_with_text(
                   severity = if_abap_behv_message=>severity-error
                   text     = 'El libro debe tener al menos 10 páginas' )
        ) TO reported-ZrLibLibro19.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD CalcularEstado.
    READ ENTITIES OF ZR_LIB_LIBRO_19 IN LOCAL MODE
      ENTITY ZrLibLibro19
        FIELDS ( NumPaginas )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_libros)
      FAILED DATA(lt_failed).

    DATA lt_update TYPE TABLE FOR UPDATE ZR_LIB_LIBRO_19\\ZrLibLibro19.
    DATA lv_estado TYPE c LENGTH 20.

    LOOP AT lt_libros INTO DATA(ls_libro).


    IF ls_libro-NumPaginas < 50.
      lv_estado = 'Muy deteriorado'.
    ELSEIF ls_libro-NumPaginas < 150.
      lv_estado = 'Deteriorado'.
    ELSEIF ls_libro-NumPaginas < 400.
      lv_estado = 'Bueno'.
    ELSE.
      lv_estado = 'Nuevo'.
    ENDIF.

      APPEND VALUE #(
        %tky            = ls_libro-%tky
        Estado          = lv_estado
        %control-Estado = if_abap_behv=>mk-on
      ) TO lt_update.
    ENDLOOP.

    MODIFY ENTITIES OF ZR_LIB_LIBRO_19 IN LOCAL MODE
      ENTITY ZrLibLibro19
        UPDATE FIELDS ( Estado )
        WITH lt_update
      REPORTED DATA(lt_reported).
  ENDMETHOD.
METHOD get_global_authorizations.
    " Sin restricciones de autorización — acceso total
    result-%create = if_abap_behv=>auth-allowed.
    result-%update = if_abap_behv=>auth-allowed.
    result-%delete = if_abap_behv=>auth-allowed.
  ENDMETHOD.
ENDCLASS.
