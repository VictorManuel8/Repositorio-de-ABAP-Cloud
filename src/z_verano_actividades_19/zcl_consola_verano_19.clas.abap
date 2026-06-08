CLASS zcl_consola_verano_19 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_consola_verano_19 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
DATA: lo_gestion TYPE REF TO zcl_gestion_verano_19,
          lt_res     TYPE zcl_gestion_verano_19=>tt_reservas,
          lv_msg     TYPE string,
          lv_opcion  TYPE char1.

    out->write( '===================================================' ).
    out->write( '   EVIDENCIAS EXAMEN: GESTIÓN DE RESERVAS VERANO   ' ).
    out->write( '===================================================' ).

    " -------------------------------------------------------------
    " FASE 1: ALTA DE RESERVAS (Escenario de prueba del enunciado)
    " -------------------------------------------------------------
    out->write( '--- EJECUTANDO ALTAS DE RESERVAS (Punto 5 y 12) ---' ).

    " Reserva 1: Laura
    CREATE OBJECT lo_gestion
      EXPORTING
        iv_nombre      = 'Laura'
        iv_apellido    = 'Sánchez'
        iv_telefono    = '600111222'
        iv_dias        = 3
        iv_actividades = 2.
    lv_msg = lo_gestion->alta_reserva( ).
    out->write( lv_msg ).

    " Reserva 2: Manuel
    CREATE OBJECT lo_gestion
      EXPORTING
        iv_nombre      = 'Manuel'
        iv_apellido    = 'Pérez'
        iv_telefono    = '600333444'
        iv_dias        = 5
        iv_actividades = 4.
    lv_msg = lo_gestion->alta_reserva( ).
    out->write( lv_msg ).

    " Reserva 3: Carmen
    CREATE OBJECT lo_gestion
      EXPORTING
        iv_nombre      = 'Carmen'
        iv_apellido    = 'Ruiz'
        iv_telefono    = '600555666'
        iv_dias        = 2
        iv_actividades = 1.
    lv_msg = lo_gestion->alta_reserva( ).
    out->write( lv_msg ).

    out->write( '---------------------------------------------------' ).

    " -------------------------------------------------------------
    " FASE 2: PROBAR FUNCIONALIDADES MEDIANTE UN CASE (Punto 9)
    " -------------------------------------------------------------
    " Vamos a pasar secuencialmente por las opciones del CASE para probarlo todo

    DO 5 TIMES.
      CASE sy-index.
        WHEN 1. lv_opcion = 'M'. " Modificación correcta
        WHEN 2. lv_opcion = 'E'. " Modificación incorrecta (Error ID inexistente)
        WHEN 3. lv_opcion = 'C'. " Consulta de una reserva concreta (ID 1)
        WHEN 4. lv_opcion = 'T'. " Consulta de todas las reservas (ID 0)
        WHEN 5. lv_opcion = 'N'. " Consulta de los primeros N registros (N = 2)
      ENDCASE.

      CASE lv_opcion.
        WHEN 'M'.
          out->write( 'Opción [M]: Modificar Reserva Existente (ID 2)' ).
          " Instanciamos un objeto temporal para invocar la modificación
          CREATE OBJECT lo_gestion EXPORTING iv_nombre = '' iv_apellido = '' iv_telefono = '' iv_dias = 0 iv_actividades = 0.

          lv_msg = lo_gestion->modificar_reserva(
            iv_id          = 2
            iv_nombre      = 'Manuel Antonio' " Modificamos el nombre
            iv_apellido    = 'Pérez'
            iv_telefono    = '999888777'      " Modificamos el teléfono
            iv_dias        = 4                " Modificamos días (Nuevo cálculo: 100 + 4*25 + 4*40 = 360)
            iv_actividades = 4
          ).
          out->write( lv_msg ).

        WHEN 'E'.
          out->write( 'Opción [E]: Modificar Reserva Inexistente (ID 99)' ).
          lv_msg = lo_gestion->modificar_reserva(
            iv_id          = 99
            iv_nombre      = 'Falso' iv_apellido = 'Falso' iv_telefono = '000' iv_dias = 1 iv_actividades = 1
          ).
          out->write( lv_msg ).

        WHEN 'C'.
          out->write( 'Opción [C]: Consultar Reserva Concreta (ID 1)' ).
          lt_res = lo_gestion->consultar_reservas( iv_id = 1 ).
          out->write( lt_res ).

        WHEN 'T'.
          out->write( 'Opción [T]: Consultar TODAS las reservas (ID 0)' ).
          lt_res = lo_gestion->consultar_reservas( iv_id = 0 ).
          out->write( lt_res ).

        WHEN 'N'.
          out->write( 'Opción [N]: Consultar Primeros N Registros (N = 2)' ).
          lt_res = lo_gestion->consultar_n_reservas( iv_n = 2 ).
          out->write( lt_res ).

      ENDCASE.
      out->write( '---------------------------------------------------' ).
    ENDDO.

    out->write( '      FIN DE LA EVALUACIÓN - PROCESO COMPLETADO     ' ).
  ENDMETHOD.
ENDCLASS.
