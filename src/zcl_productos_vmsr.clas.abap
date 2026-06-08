CLASS zcl_productos_vmsr DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    METHODS:
         Insertar
            IMPORTING i_productos TYPE zproducto_19,
         Buscar_por_id
            IMPORTING i_id TYPE zproducto_id_19
                EXPORTING i_producto TYPE zproducto_19,
         Listar_todos
            CHANGING i_nombre TYPE zproducto_tab_19,
         Modificar
            IMPORTING i_productos TYPE zproducto_19
                EXPORTING o_valido TYPE abap_bool,
         Borrar
            IMPORTING i_productos TYPE zproducto_19
                EXPORTING o_vallido TYPE abap_bool.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_PRODUCTOS_VMSR IMPLEMENTATION.


    METHOD Insertar.
        INSERT zproducto_19 FROM @i_productos.
    ENDMETHOD.


    METHOD Buscar_por_id.
        SELECT SINGLE * FROM zproducto_19
            WHERE id = @i_id
            INTO @i_producto.
    ENDMETHOD.


    METHOD Listar_todos.
        DATA lt_productos TYPE zproducto_tab_19.
        SELECT * FROM zproducto_19
            INTO TABLE @lt_productos.
            i_nombre = lt_productos.
    ENDMETHOD.


    METHOD Modificar.
        MODIFY zproducto_19 FROM @i_productos.
        IF sy-subrc = 0.
            o_valido = abap_true.
        ELSE.
            o_valido = abap_false.
        ENDIF.
    ENDMETHOD.


    METHOD Borrar.
        DELETE zproducto_19 FROM @i_productos.
        IF sy-subrc = 0.
            o_vallido = abap_true.
        ELSE.
            o_vallido = abap_false.
        ENDIF.
    ENDMETHOD.
ENDCLASS.
