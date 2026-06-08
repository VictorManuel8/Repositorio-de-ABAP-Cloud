CLASS zcl_gestion_verano_19 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    TYPES: ty_reserva TYPE ztab_verano_19,
           tt_reservas TYPE STANDARD TABLE OF ztab_verano_19 WITH DEFAULT KEY.

    METHODS constructor
      IMPORTING
        iv_nombre      TYPE string
        iv_apellido    TYPE string
        iv_telefono    TYPE string
        iv_dias        TYPE i
        iv_actividades TYPE i.

    METHODS alta_reserva
      RETURNING VALUE(rv_mensaje) TYPE string.

    METHODS modificar_reserva
      IMPORTING
        iv_id          TYPE zde_reserva_id_19
        iv_nombre      TYPE string
        iv_apellido    TYPE string
        iv_telefono    TYPE string
        iv_dias        TYPE i
        iv_actividades TYPE i
      RETURNING VALUE(rv_mensaje) TYPE string.

    METHODS consultar_reservas
      IMPORTING
        iv_id              TYPE zde_reserva_id_19
      RETURNING VALUE(rt_reservas) TYPE tt_reservas.

   METHODS consultar_n_reservas
      IMPORTING
        iv_n               TYPE i
      RETURNING VALUE(rt_reservas) TYPE tt_reservas.
  PROTECTED SECTION.
  PRIVATE SECTION.

    DATA: mv_nombre      TYPE string,
          mv_apellido    TYPE string,
          mv_telefono    TYPE string,
          mv_dias        TYPE i,
          mv_actividades TYPE i.

    METHODS calcular_importe
      IMPORTING
        iv_dias           TYPE i
        iv_actividades    TYPE i
      RETURNING VALUE(rv_total) TYPE zde_importe_19.

    METHODS generar_id_reserva
      RETURNING VALUE(rv_id) TYPE zde_reserva_id_019.
ENDCLASS.



CLASS zcl_gestion_verano_19 IMPLEMENTATION.

METHOD constructor.
    me->mv_nombre      = iv_nombre.
    me->mv_apellido    = iv_apellido.
    me->mv_telefono    = iv_telefono.
    me->mv_dias        = iv_dias.
    me->mv_actividades = iv_actividades.
  ENDMETHOD.


METHOD calcular_importe.
    rv_total = 100 + ( iv_actividades * 25 ) + ( iv_dias * 40 ).
  ENDMETHOD.

  METHOD generar_id_reserva.
    DATA: lv_max_id TYPE zde_reserva_id_19.

    " Buscamos el mayor ID existente en la tabla
    SELECT MAX( id_reserva ) FROM ztab_verano_19 INTO @lv_max_id.

    IF sy-subrc = 0 AND lv_max_id > 0.
      rv_id = lv_max_id + 1.
    ELSE.
      rv_id = 1. " Si no hay registros previos, empezamos en 1
    ENDIF.
  ENDMETHOD.

  METHOD alta_reserva.
    DATA: ls_tabla TYPE ztab_verano_19.

    " Asignamos campos obligatorios y cálculos automáticos
    ls_tabla-id_reserva      = me->generar_id_reserva( ).
    ls_tabla-nombre_cliente  = me->mv_nombre.
    ls_tabla-apellido_cliente = me->mv_apellido.
    ls_tabla-telefono        = me->mv_telefono.
    ls_tabla-importe_total   = me->calcular_importe( iv_dias = me->mv_dias iv_actividades = me->mv_actividades ).
    ls_tabla-moneda          = 'EUR'.

    " Insertar registro en la base de datos
    INSERT ztab_verano_19 FROM @ls_tabla.

    IF sy-subrc = 0.
      rv_mensaje = |Reserva creada correctamente con ID { ls_tabla-id_reserva }|.
    ELSE.
      rv_mensaje = 'Error al crear la reserva'.
    ENDIF.
  ENDMETHOD.

  METHOD modificar_reserva.
    DATA: ls_tabla TYPE ztab_verano_19.

    " Comprobamos si el ID de la reserva existe
    SELECT SINGLE * FROM ztab_verano_19
      WHERE id_reserva = @iv_id
      INTO @ls_tabla.

    IF sy-subrc <> 0.
      rv_mensaje = |Error: no existe ninguna reserva con ese ID { iv_id }|.
      RETURN.
    ENDIF.

    " Si existe, actualizamos con los nuevos datos y recalculamos el importe
    ls_tabla-nombre_cliente   = iv_nombre.
    ls_tabla-apellido_cliente = iv_apellido.
    ls_tabla-telefono         = iv_telefono.
    ls_tabla-importe_total    = me->calcular_importe( iv_dias = iv_dias iv_actividades = iv_actividades ).

    UPDATE ztab_verano_19 FROM @ls_tabla.

    IF sy-subrc = 0.
      rv_mensaje = 'Reserva modificada correctamente'.
    ELSE.
      rv_mensaje = 'Error al modificar la reserva'.
    ENDIF.
  ENDMETHOD.

  METHOD consultar_reservas.
    IF iv_id = 0.
      " Si es 0, devolvemos todos los registros
      SELECT * FROM ztab_verano_19 INTO TABLE @rt_reservas.
    ELSE.
      " Si es un ID concreto, devolvemos solo ese registro
      SELECT * FROM ztab_verano_19 WHERE id_reserva = @iv_id INTO TABLE @rt_reservas.
    ENDIF.
  ENDMETHOD.

  METHOD consultar_n_reservas.
    " Devolvemos los primeros N registros ordenados por ID
    SELECT * FROM ztab_verano_19
      ORDER BY id_reserva ASCENDING
      INTO TABLE @rt_reservas
      UP TO @iv_n ROWS.
  ENDMETHOD.
ENDCLASS.
