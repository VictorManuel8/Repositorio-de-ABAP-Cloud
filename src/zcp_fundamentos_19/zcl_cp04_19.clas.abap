CLASS zcl_cp04_19 DEFINITION
  PUBLIC FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zcl_cp04_19 IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    " --- Tabla interna con tipo del diccionario ---
    DATA lt_reservas TYPE ztt_bookings_19.
    DATA ls_reserva  TYPE zst_booking_19.

    " --- Carga de datos iniciales ---
    lt_reservas = VALUE #(
      ( id_reserva = 1  aerolinea = 'LH' num_vuelo = '0400' pasajero = 'Ana García'   fecha = '20260515' precio = '899.00'  estado = 'A' )
      ( id_reserva = 2  aerolinea = 'IB' num_vuelo = '3740' pasajero = 'Carlos López' fecha = '20260515' precio = '120.00'  estado = 'A' )
      ( id_reserva = 3  aerolinea = 'AA' num_vuelo = '0017' pasajero = 'John Smith'   fecha = '20260520' precio = '450.50'  estado = 'A' )
      ( id_reserva = 4  aerolinea = 'LH' num_vuelo = '0455' pasajero = 'María Pérez'  fecha = '20260520' precio = '310.75'  estado = 'A' )
      ( id_reserva = 5  aerolinea = 'IB' num_vuelo = '3740' pasajero = 'Pedro Ruiz'   fecha = '20260515' precio = '120.00'  estado = 'C' )
      ( id_reserva = 6  aerolinea = 'SQ' num_vuelo = '0026' pasajero = 'Lisa Tan'     fecha = '20260601' precio = '1250.00' estado = 'A' )
      ( id_reserva = 7  aerolinea = 'LH' num_vuelo = '0400' pasajero = 'Hans Müller'  fecha = '20260515' precio = '899.00'  estado = 'A' )
      ( id_reserva = 8  aerolinea = 'AA' num_vuelo = '0064' pasajero = 'Sarah Jones'  fecha = '20260525' precio = '510.00'  estado = 'A' )
    ).

    out->write( '=== TABLA INICIAL ===' ).
    out->write( lt_reservas ).

    " =====================================================
    " TAREA 2.1 - Altas
    " =====================================================
    out->write( '=== TAREA 2.1: Altas ===' ).

    APPEND VALUE #( id_reserva = 9  aerolinea = 'IB' num_vuelo = '3950'
                    pasajero = 'Elena Martín' fecha = '20260601'
                    precio = '275.30' estado = 'A' ) TO lt_reservas.

    APPEND VALUE #( id_reserva = 10 aerolinea = 'LH' num_vuelo = '2030'
                    pasajero = 'Franz Weber' fecha = '20260610'
                    precio = '95.00' estado = 'A' ) TO lt_reservas.

    out->write( lt_reservas ).

    " =====================================================
    " TAREA 2.2 - Modificaciones
    " =====================================================
    out->write( '=== TAREA 2.2: Modificaciones ===' ).

    READ TABLE lt_reservas
      WITH KEY id_reserva = 3
      TRANSPORTING NO FIELDS.

    IF sy-subrc = 0.
      lt_reservas[ sy-tabix ]-precio = '480.00'.
    ENDIF.

    LOOP AT lt_reservas REFERENCE INTO DATA(lr_reserva)
      WHERE aerolinea = 'LH'.
      lr_reserva->precio = lr_reserva->precio * '0.90'.
    ENDLOOP.

    out->write( '-- Reserva ID 3:' ).
    out->write( lt_reservas[ id_reserva = 3 ] ).

    out->write( '-- Reservas LH con descuento:' ).
    LOOP AT lt_reservas INTO ls_reserva WHERE aerolinea = 'LH'.
      out->write( ls_reserva ).
    ENDLOOP.

    " =====================================================
    " TAREA 2.3 - Cancelaciones y borrados
    " =====================================================
    out->write( '=== TAREA 2.3: Cancelaciones y borrados ===' ).

    READ TABLE lt_reservas
      WITH KEY id_reserva = 4
      TRANSPORTING NO FIELDS.

    IF sy-subrc = 0.
      lt_reservas[ sy-tabix ]-estado = 'C'.
    ENDIF.

    DATA lv_borrados TYPE i.
    LOOP AT lt_reservas INTO ls_reserva WHERE estado = 'C'.
      lv_borrados = lv_borrados + 1.
    ENDLOOP.

    DELETE lt_reservas WHERE estado = 'C'.

    out->write( |Registros eliminados: { lv_borrados }| ).
    out->write( lt_reservas ).

    " =====================================================
    " TAREA 2.4 - Búsquedas
    " =====================================================
    out->write( '=== TAREA 2.4: Búsquedas ===' ).

    READ TABLE lt_reservas
      WITH KEY pasajero = 'Lisa Tan'
      TRANSPORTING NO FIELDS.

    IF sy-subrc = 0.
      out->write( 'Lisa Tan tiene una reserva activa.' ).
    ELSE.
      out->write( 'No se encontró reserva para Lisa Tan.' ).
    ENDIF.

    READ TABLE lt_reservas
      WITH KEY id_reserva = 6
      REFERENCE INTO DATA(lr_reserva6).

    IF sy-subrc = 0.
      out->write( '-- Datos reserva ID 6:' ).
      out->write( lr_reserva6->* ).
    ENDIF.

    DATA(lv_pasajero1) = lt_reservas[ id_reserva = 1 ]-pasajero.
    out->write( |Pasajero reserva ID 1: { lv_pasajero1 }| ).

    " =====================================================
    " TAREA 2.5 - Agrupación por aerolínea
    " =====================================================
    out->write( '=== TAREA 2.5: Informe por aerolínea ===' ).

    LOOP AT lt_reservas INTO DATA(ls_grupo)
      GROUP BY ls_grupo-aerolinea
      ASCENDING
      ASSIGNING FIELD-SYMBOL(<grupo>).

      DATA lv_num_reservas TYPE i.
      DATA lv_precio_total TYPE zde_flight_price_19.

      CLEAR: lv_num_reservas, lv_precio_total.

      LOOP AT GROUP <grupo> INTO DATA(ls_miembro).
        lv_num_reservas = lv_num_reservas + 1.
        lv_precio_total = lv_precio_total + ls_miembro-precio.
      ENDLOOP.

      DATA(lv_precio_medio) = round( val = lv_precio_total / lv_num_reservas
                                     dec = 2 ).

      out->write( |Aerolínea: { ls_grupo-aerolinea } | &
                  |Reservas: { lv_num_reservas } | &
                  |Total: { lv_precio_total } € | &
                  |Media: { lv_precio_medio } €| ).

    ENDLOOP.
    " =====================================================
    " TAREA 4.6 - REFLEXIÓN
    " =====================================================
    out->write( '=== TAREA 4.6: Reflexión ===' ).
    out->write( '--- Ventajas de tipos del diccionario ---' ).
    out->write( '1. REUTILIZACIÓN: ZST_BOOKING_19 puede usarse en' ).
    out->write( '   clases, CDS views, APIs y Fiori apps.' ).
    out->write( '   Un TYPES local solo existe en su clase.' ).
    out->write( '2. CENTRALIZACIÓN: cambiar un campo en el' ).
    out->write( '   diccionario afecta a todos los objetos.' ).
    out->write( '   Con tipos locales hay que cambiar cada clase.' ).
    out->write( '3. SEMÁNTICA: los elementos de datos tienen' ).
    out->write( '   etiquetas y textos que aparecen automáticamente' ).
    out->write( '   en pantallas, ALV y Fiori.' ).
    out->write( '4. DOCUMENTACIÓN: se puede añadir ayuda F4,' ).
    out->write( '   textos descriptivos y documentación.' ).

    out->write( '--- Cuándo usar TYPES locales ---' ).
    out->write( '1. Tipos auxiliares internos de un método.' ).
    out->write( '2. Prototipos o desarrollos temporales.' ).
    out->write( '3. Resultados de transformación sin uso externo.' ).
    out->write( '4. Combinación de campos de varias estructuras' ).
    out->write( '   para uso exclusivo dentro de un LOOP.' ).

    out->write( '--- Elementos de datos vs dominios ---' ).
    out->write( 'ABAP CLÁSICO: dos niveles.' ).
    out->write( '  - Dominio: tipo base, longitud, valores fijos.' ).
    out->write( '  - Elemento de dato: referencia al dominio' ).
    out->write( '    y añade etiquetas y ayuda de búsqueda.' ).
    out->write( 'ABAP CLOUD: un solo nivel.' ).
    out->write( '  - Los dominios no están disponibles.' ).
    out->write( '  - El elemento de dato define directamente' ).
    out->write( '    tipo, longitud y etiquetas. Más simple.' ).
  ENDMETHOD.

ENDCLASS.
