CLASS zcl_repaso_19 DEFINITION
  PUBLIC FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

  PRIVATE SECTION.
    METHODS:
      insert_empleado  IMPORTING io_out TYPE REF TO if_oo_adt_classrun_out,
      select_empleados IMPORTING io_out TYPE REF TO if_oo_adt_classrun_out,
      update_empleado  IMPORTING io_out TYPE REF TO if_oo_adt_classrun_out,
      modify_empleado  IMPORTING io_out TYPE REF TO if_oo_adt_classrun_out,
      delete_empleado  IMPORTING io_out TYPE REF TO if_oo_adt_classrun_out.

ENDCLASS.

CLASS zcl_repaso_19 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    out->write( '=== CRUD ZREPASO_19 ===' ).

    " 1. Insertamos los 4 empleados
    insert_empleado(  io_out = out ).

    " 2. Vemos todos los empleados insertados
    out->write( ' ' ).
    select_empleados( io_out = out ).

    " 3. Modificamos el salario de Ana con UPDATE
    out->write( ' ' ).
    update_empleado(  io_out = out ).

    " 4. Usamos MODIFY para insertar/actualizar a Carlos
    out->write( ' ' ).
    modify_empleado(  io_out = out ).


    out->write( ' ' ).
    out->write( '--- ESTADO FINAL DE LA TABLA ---' ).
    select_empleados( io_out = out ).

    out->write( ' ' ).
    delete_empleado(  io_out = out ).

  ENDMETHOD.


  METHOD insert_empleado.
    DATA ls_emp TYPE zrepaso_19.


    ls_emp-client       = sy-mandt.
    ls_emp-id_empleado  = '000001'.
    ls_emp-nombre       = 'Ana García'.
    ls_emp-departamento = 'RRHH'.
    ls_emp-salario      = '2500.00'.
    ls_emp-fecha_alta   = cl_abap_context_info=>get_system_date( ).
    ls_emp-activo       = 'X'.
    INSERT zrepaso_19 FROM @ls_emp.
    IF sy-subrc = 0.
      io_out->write( 'INSERT OK: Ana García (ID 000001) - RRHH - 2500€' ).
    ELSE.
      io_out->write( 'INSERT ERROR: Ana García ya existe' ).
    ENDIF.


    CLEAR ls_emp.
    ls_emp-client       = sy-mandt.
    ls_emp-id_empleado  = '000003'.
    ls_emp-nombre       = 'Pedro Martínez'.
    ls_emp-departamento = 'Ventas'.
    ls_emp-salario      = '3100.00'.
    ls_emp-fecha_alta   = cl_abap_context_info=>get_system_date( ).
    ls_emp-activo       = 'X'.
    INSERT zrepaso_19 FROM @ls_emp.
    IF sy-subrc = 0.
      io_out->write( 'INSERT OK: Pedro Martínez (ID 000003) - Ventas - 3100€' ).
    ELSE.
      io_out->write( 'INSERT ERROR: Pedro Martínez ya existe' ).
    ENDIF.


    CLEAR ls_emp.
    ls_emp-client       = sy-mandt.
    ls_emp-id_empleado  = '000004'.
    ls_emp-nombre       = 'Laura Sánchez'.
    ls_emp-departamento = 'Contabilidad'.
    ls_emp-salario      = '2800.00'.
    ls_emp-fecha_alta   = cl_abap_context_info=>get_system_date( ).
    ls_emp-activo       = 'X'.
    INSERT zrepaso_19 FROM @ls_emp.
    IF sy-subrc = 0.
      io_out->write( 'INSERT OK: Laura Sánchez (ID 000004) - Contabilidad - 2800€' ).
    ELSE.
      io_out->write( 'INSERT ERROR: Laura Sánchez ya existe' ).
    ENDIF.

  ENDMETHOD.


  METHOD select_empleados.
    SELECT * FROM zrepaso_19 INTO TABLE @DATA(lt_emp).
    IF sy-subrc = 0.
      io_out->write( '--- LISTA DE EMPLEADOS ---' ).
      LOOP AT lt_emp INTO DATA(ls_emp).
        io_out->write( |ID: { ls_emp-id_empleado } | &
                       |Nombre: { ls_emp-nombre } | &
                       |Dept: { ls_emp-departamento } | &
                       |Salario: { ls_emp-salario } | &
                       |Activo: { ls_emp-activo }| ).
      ENDLOOP.
    ELSE.
      io_out->write( 'SELECT: No hay registros en la tabla' ).
    ENDIF.
  ENDMETHOD.


  METHOD update_empleado.
    UPDATE zrepaso_19
      SET salario      = '3200.00',
          departamento = 'Dirección'
      WHERE id_empleado = '000001'.
    IF sy-subrc = 0.
      io_out->write( 'UPDATE OK: Ana García - nuevo salario 3200€ y dept Dirección' ).
    ELSE.
      io_out->write( 'UPDATE ERROR: No se encontró el registro 000001' ).
    ENDIF.
  ENDMETHOD.


  METHOD modify_empleado.
    DATA ls_emp TYPE zrepaso_19.
    ls_emp-client       = sy-mandt.
    ls_emp-id_empleado  = '000002'.
    ls_emp-nombre       = 'Carlos López'.
    ls_emp-departamento = 'IT'.
    ls_emp-salario      = '4000.00'.
    ls_emp-fecha_alta   = cl_abap_context_info=>get_system_date( ).
    ls_emp-activo       = 'X'.

    MODIFY zrepaso_19 FROM @ls_emp.
    IF sy-subrc = 0.
      io_out->write( 'MODIFY OK: Carlos López (ID 000002) - IT - 4000€' ).
    ELSE.
      io_out->write( 'MODIFY ERROR: No se pudo ejecutar el MODIFY' ).
    ENDIF.
  ENDMETHOD.


  METHOD delete_empleado.
    DELETE FROM zrepaso_19 WHERE id_empleado = '000003'.
    IF sy-subrc = 0.
      io_out->write( 'DELETE OK: Pedro Martínez (ID 000003) eliminado' ).
    ELSE.
      io_out->write( 'DELETE ERROR: No se encontró el registro 000003' ).
    ENDIF.
  ENDMETHOD.

ENDCLASS.

