CLASS zcl_consola_19 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_CONSOLA_19 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
*DATA(emp1) = NEW zcl_empleado_fijo_19(
            "i_nombre = 'Victor'
            "i_dni = '12345678T'
            "i_salario_base = 10000
            "i_anyo = 5 ).

    "emp1->mv_num_anios = 5.
    "out->write( emp1->get_ficha( ) ).

*Cuando queremos ejecutar en nuestra consola el dia que es hoy y el dia que sera mañana.
*    DATA(lv_hoy) = cl_abap_context_info=>get_system_date( ).
*    out->write( lv_hoy ).
*    DATA lv_manana TYPE d.
*    lv_manana = cl_abap_context_info=>gey Type d.

*    out->write( lv_manana ).

*Calcular los dias que tienes de vida en funcion de la edad.
*DATA lv_fecha_nacimiento TYPe d.
*DATA lv_fecha_hoy TYPE d.
*lv_fecha_hoy = cl_abap_context_info=>get_system_date( ).
*lv_fecha_nacimiento = '19880427'.
*        out->write( | Nací el { lv_fecha_nacimiento } | ).
*        out->write( | Hoy es { lv_fecha_hoy } | ).
*        data(lv_dias_vividos) = lv_fecha_hoy - lv_fecha_nacimiento.
*        out->write( |Han pasado { lv_dias_vividos } días | ).
*
*        data(lv_semanas_vividas) = lv_dias_vividos / 7.
*        out->write( |Han pasado { lv_semanas_vividas } semanas | ).
*
*        data(lv_meses_vividas) = lv_dias_vividos / 30.
*        out->write( |Han pasado { lv_meses_vividas } meses | ).
*
*        data(lv_anios_vividas) = lv_dias_vividos / 365.
*        out->write( |Han pasado { lv_anios_vividas } años | ).

* Cuando queremos ejecutar la fecha de hoy y la hora actual UTC.
*DATA(lv_utc) = utclong_current(  ).
*out->write( lv_utc ) faltan datos.

*Uso de texto traducible en ABAP.
*out->write( TEXT-001 ).
*out->write( '¿Cómo estás?'(hau) ).

*Funciones de cadenas integradas.
*Data lv_integer Type i.
*lv_integer = numofchar( 'Victor' ).
*out->write( lv_integer ).
*lv_integer = find( val = 'Victor' sub = 'i' ).
*out->write( lv_integer ).

*Implementar un join anidado.
*SELECT carrier~name,
*       connection~city_from,
*       connection~city_to,
*       flight~flight_date,
*       flight~price,
*       flight~currency
*  FROM sflight AS flight
*  JOIN spfli AS connection
*    ON flight~connid = connection~connid
*  JOIN scarr AS carrier
*    ON flight~carrid = carrier~carrid
*  WHERE carrier~name = 'Lufthansa'
*    AND connection~city_from = 'Frankfurt'
*    AND connection~city_to = 'New York'
*    AND flight~flight_date >= .

*Cuando queremos convertir una cifra en varios tipos.
*   select from /dmo/carrier
*    fields carrier_id,
*           cast( '123456789' as dats ) as date, este es la cifra que vamos a transformar y el tipo.
*            @c_number as constant Type i.
*    data lv_fecha type char9. este es la longitud de la cifra en cuestion.
*    lv_fecha = '123456789'.
*    data(lv_fecha2) = cast d( lv_fecha ). Este es el tipo al que queremos transformar Fecha.
*    out->write( lv_fecha2 ).

*Ejecutar en nuestra consola un comando que nos traiga de vuelta ciertos parametros de una tabla.
*    select from /dmo/customer
*    fields customer_id, first_name, last_name,
*        case title
*            when'Mrs'
*                then'MISSES'
*            when'Mr'
*                then'MISTER'
*            else''
*        end as title_long.

*Como calcular los asientos libres desde nuestra tabla de vuelos  y ademas comprobar los dias que quedan hasta la fecha de salida
*DATA lv_today type d value '20260514'.
*Data(lv_today) = cl_abap_context_info=>get_system_date(  ).
*SELECT FROM /dmo/flight
*  FIELDS carrier_id,
*         connection_id,
*         flight_date,
*         seats_max,
*         seats_occupied,
*         seats_max - seats_occupied AS seats_free,
*         dats_days_between( @lv_today, flight_date ) as days_untill_departure,
*         ( CAST( seats_occupied as FLTP ) * CAST( 100 as FLTP ) ) / CAST( seats_max as FLTP ) AS percentage "para calcular el porcentage de asientos que quedan libres.
*         WHERE flight_date >= @lv_today
*  INTO TABLE @DATA(lt_flight).
*      out->write( lt_flight ).

*Crear una tabla de clientes e incluirle algunos datos extras.
*    SELECT FROM /dmo/customer
*    FIELDS customer_id,
*           street && ',' && ' ' && postal_code && ' ' && city AS address_exp,
*            concat( 'Hola', 'Adios' ) as hola,
*            postal_code,
*            substring( postal_code, 2, 2 ) as subcadena " aqui añadimos el codigo postal para ejecutarlo en nuestra consola.
*            WHERE country_code = 'ES'
*            INTO TABLE @DATA(result_concat).
*            out->write( result_concat ).

*Cuando queremos ejecutar el dia de la semana de hoy y nos muestre el nombre del mismo
*    DATA lv_hoy TYPE d.
*    lv_hoy = '20260514'.
*    SELECT SINGLE FROM /dmo/carrier
*        FIELDS
*            is_valid( @lv_hoy ) as valido,
*            weekday( @lv_hoy ) as dia_semana
*            INTO @DATA(ls_carrier).
*        if sy-subrc = 0.
*            out->write( ls_carrier ).
*
*        endif.

*Otro codigo para que nos devuelva en nuestra consola el dia en texto.
*DATA lv_hoy TYPE d.
*     lv_hoy = '20260514'.
*
*    SELECT SINGLE FROM /dmo/carrier
*        FIELDS
*            CASE is_valid( @lv_hoy )
*                WHEN 1 THEN 'SI'
*                ELSE 'NO'
*            END AS valido,
*
*            CASE weekday( @lv_hoy )
*                WHEN 0 THEN 'Lunes'
*                WHEN 1 THEN 'Martes'
*                WHEN 2 THEN 'Miércoles'
*                WHEN 3 THEN 'Jueves'
*                WHEN 4 THEN 'Viernes'
*                WHEN 5 THEN 'Sábado'
*                WHEN 6 THEN 'Domingo'
*                ELSE 'Desconocido'
*            END AS dia_semana
*        INTO @DATA(ls_carrier).
*
*    IF sy-subrc = 0.
*        out->write( ls_carrier ).
*    ENDIF.

*Cuando queremos agrupar nuestra clase con los datos de los vuelos en orden por tipo de moneda y en orden descendente de mayor a menor por el valor del vuelo.
*SELECT FROM /dmo/flight
*    FIELDS  *
*    ORDER BY
*            currency_code ASCENDING,
*            price ASCENDING
*    INTO TABLE @DATA(lt_flight).
*    if sy-subrc = 0.
*    out->write( lt_flight ).
*    ENDIF.

*    FIELDS connection_id,
*           currency_code,
*           CAST( AVG( price ) AS DEC( 15, 2 ) ) AS precio_medio,
*           COUNT(*) AS num_vuelos,
*           MIN( price ) AS precio_min,
*           MAX( price ) AS precio_max
*    GROUP BY currency_code, connection_id.

*Agrupar campos.
*    SELECT DISTINCT connection_id,
*                    carrier_id,
*                    currency_code, " Estos son los parametros por los que nos va a agrupar nuestros datos.
*                    plane_type_id,
*                    seats_max,
*                    seats_occupied
*                    FROM /dmo/flight
*        ORDER BY
*                connection_id ASCENDING " esta funcion es la que nos indica que el orden es ascendente.
*        INTO TABLE @DATA(lt_flight).
*        IF sy-subrc = 0.
*        out->write( lt_flight ).
*        ENDIF.

*Metodo alternativo al uso de ORDER BY, ahora con SORT.
*TYPES: BEGIN OF ty_airport,
*             airport  TYPE c LENGTH 3,
*             country  TYPE c LENGTH 2,
*             hub_type TYPE c LENGTH 1,
*           END OF ty_airport.
*
*    DATA: lt_airports TYPE STANDARD TABLE OF ty_airport.
*
*    APPEND VALUE #( airport = 'FRA'  country = 'DE'  hub_type = 'I' ) TO lt_airports.
*    APPEND VALUE #( airport = 'MAD'  country = 'ES'  hub_type = 'I' ) TO lt_airports.
*    APPEND VALUE #( airport = 'FRA'  country = 'DE'  hub_type = 'I' ) TO lt_airports.
*    APPEND VALUE #( airport = 'JFK'  country = 'US'  hub_type = 'I' ) TO lt_airports.
*    APPEND VALUE #( airport = 'MAD'  country = 'ES'  hub_type = 'N' ) TO lt_airports.
*    APPEND VALUE #( airport = 'FRA'  country = 'DE'  hub_type = 'R' ) TO lt_airports.
*    APPEND VALUE #( airport = 'BCN'  country = 'ES'  hub_type = 'N' ) TO lt_airports.
*    APPEND VALUE #( airport = 'BCN'  country = 'ES'  hub_type = 'N' ) TO lt_airports.
*    APPEND VALUE #( airport = 'MAD'  country = 'ES'  hub_type = 'I' ) TO lt_airports.
*
*    " ── ANTES ──────────────────────────────────────────────────────
*    out->write( '=== ANTES del SORT y DELETE ===' ).
*    LOOP AT lt_airports INTO DATA(ls).
*      out->write( |{ ls-airport } { ls-country } { ls-hub_type }| ).
*    ENDLOOP.
*
*    " ── CASO 1: un campo ───────────────────────────────────────────
*    DATA lt_caso1 LIKE lt_airports.
*    lt_caso1 = lt_airports.
*    SORT lt_caso1 BY airport.
*    DELETE ADJACENT DUPLICATES FROM lt_caso1 COMPARING airport.
*
*    out->write( ' ' ).
*    out->write( '=== CASO 1: COMPARING airport ===' ).
*    LOOP AT lt_caso1 INTO ls.
*      out->write( |{ ls-airport } { ls-country } { ls-hub_type }| ).
*    ENDLOOP.
*
*    " ── CASO 2: dos campos ─────────────────────────────────────────
*    DATA lt_caso2 LIKE lt_airports.
*    lt_caso2 = lt_airports.
*    SORT lt_caso2 BY airport country.
*    DELETE ADJACENT DUPLICATES FROM lt_caso2 COMPARING airport country.
*
*    out->write( ' ' ).
*    out->write( '=== CASO 2: COMPARING airport country ===' ).
*    LOOP AT lt_caso2 INTO ls.
*      out->write( |{ ls-airport } { ls-country } { ls-hub_type }| ).
*    ENDLOOP.
*
*    " ── CASO 3: tres campos ────────────────────────────────────────
*    DATA lt_caso3 LIKE lt_airports.
*    lt_caso3 = lt_airports.
*    SORT lt_caso3 BY airport country hub_type.
*    DELETE ADJACENT DUPLICATES FROM lt_caso3 COMPARING airport country hub_type.
*
*    out->write( ' ' ).
*    out->write( '=== CASO 3: COMPARING airport country hub_type ===' ).
*    LOOP AT lt_caso3 INTO ls.
*      out->write( |{ ls-airport } { ls-country } { ls-hub_type }| ).
*    ENDLOOP.

*Metodo CORRESPONDING, mover datos de una tabla a otra, siempre y cuando coincidan en ambas estructuras.

*    TYPES: BEGIN OF ty_vuelo,
*             airline_id   TYPE c LENGTH 3,   " <── campo común
*             flight_num   TYPE c LENGTH 4,   " <── campo común
*             airport_from TYPE c LENGTH 3,
*             airport_to   TYPE c LENGTH 3,
*             price        TYPE p LENGTH 8 DECIMALS 2,
*           END OF ty_vuelo.
*
*    TYPES: BEGIN OF ty_reserva,
*             airline_id  TYPE c LENGTH 3,   " <── campo común
*             flight_num  TYPE c LENGTH 4,   " <── campo común
*             customer_id TYPE c LENGTH 6,
*             seat        TYPE c LENGTH 4,
*             status      TYPE c LENGTH 1,   " B=Booked C=Cancelled
*           END OF ty_reserva.
*
*    " ──────────────────────────────────────────────────────────────
*    "  ESTRUCTURAS
*    " ──────────────────────────────────────────────────────────────
*    DATA: ls_vuelo   TYPE ty_vuelo,
*          ls_reserva TYPE ty_reserva.
*
*    " ──────────────────────────────────────────────────────────────
*    "  TABLAS INTERNAS
*    " ──────────────────────────────────────────────────────────────
*    DATA: lt_vuelos   TYPE TABLE OF ty_vuelo,
*          lt_reservas TYPE TABLE OF ty_reserva.
*
*    " ──────────────────────────────────────────────────────────────
*    "  DATOS DE PRUEBA — vuelos
*    " ──────────────────────────────────────────────────────────────
*    APPEND VALUE #( airline_id = 'IB'  flight_num = '0034'
*                    airport_from = 'MAD'  airport_to = 'FRA'
*                    price = '250.00' ) TO lt_vuelos.
*
*    APPEND VALUE #( airline_id = 'IB'  flight_num = '0101'
*                    airport_from = 'MAD'  airport_to = 'JFK'
*                    price = '680.00' ) TO lt_vuelos.
*
*    APPEND VALUE #( airline_id = 'LH'  flight_num = '0400'
*                    airport_from = 'FRA'  airport_to = 'BCN'
*                    price = '190.00' ) TO lt_vuelos.
*
*    " ──────────────────────────────────────────────────────────────
*    "  DATOS DE PRUEBA — reservas
*    " ──────────────────────────────────────────────────────────────
*    APPEND VALUE #( airline_id = 'IB'  flight_num = '0034'
*                    customer_id = 'C00001'  seat = '12A'
*                    status = 'B' ) TO lt_reservas.
*
*    APPEND VALUE #( airline_id = 'IB'  flight_num = '0034'
*                    customer_id = 'C00002'  seat = '12B'
*                    status = 'B' ) TO lt_reservas.
*
*    APPEND VALUE #( airline_id = 'LH'  flight_num = '0400'
*                    customer_id = 'C00003'  seat = '01C'
*                    status = 'C' ) TO lt_reservas.
*
*    " ──────────────────────────────────────────────────────────────
*    "  DEMO CORRESPONDING
*    " ──────────────────────────────────────────────────────────────
*
*    " ── Mover ls_vuelo → ls_reserva con CORRESPONDING ─────────────
*    " Solo se mueven airline_id y flight_num (campos con mismo nombre)
*    " airport_from, airport_to, price  → se ignoran (no existen en ty_reserva)
*    " customer_id, seat, status        → NO se tocan (no existen en ty_vuelo)
*
*    READ TABLE lt_vuelos INTO ls_vuelo INDEX 1.
*
*    out->write( '=== ls_vuelo (origen) ===' ).
*    out->write( |airline_id:   { ls_vuelo-airline_id }| ).
*    out->write( |flight_num:   { ls_vuelo-flight_num }| ).
*    out->write( |airport_from: { ls_vuelo-airport_from }| ).
*    out->write( |airport_to:   { ls_vuelo-airport_to }| ).
*    out->write( |price:        { ls_vuelo-price }| ).
*
*    ls_reserva-customer_id = 'C00099'.   " simulamos que ya tenía datos
*    ls_reserva-seat        = '33F'.
*    ls_reserva-status      = 'B'.
*
*    out->write( ' ' ).
*    out->write( '=== ls_reserva ANTES del CORRESPONDING ===' ).
*    out->write( |airline_id:  { ls_reserva-airline_id }| ).
*    out->write( |flight_num:  { ls_reserva-flight_num }| ).
*    out->write( |customer_id: { ls_reserva-customer_id }| ).
*    out->write( |seat:        { ls_reserva-seat }| ).
*    out->write( |status:      { ls_reserva-status }| ).
*
*    " ── El CORRESPONDING ──────────────────────────────────────────
*    MOVE-CORRESPONDING ls_vuelo TO ls_reserva.
*
*    out->write( ' ' ).
*    out->write( '=== ls_reserva DESPUÉS del CORRESPONDING ===' ).
*    out->write( |airline_id:  { ls_reserva-airline_id }| ).   " ← vino de ls_vuelo
*    out->write( |flight_num:  { ls_reserva-flight_num }| ).   " ← vino de ls_vuelo
*    out->write( |customer_id: { ls_reserva-customer_id }| ).  " ← NO tocado
*    out->write( |seat:        { ls_reserva-seat }| ).         " ← NO tocado
*    out->write( |status:      { ls_reserva-status }| ).       " ← NO tocado
*
*    out->write( ' ' ).
*    out->write( '=== REGLA ===' ).
*    out->write( 'Solo viajan los campos cuyo nombre coincide en ambas estructuras.' ).
*    out->write( 'El resto de campos del destino conservan su valor anterior.' ).

*    " ──────────────────────────────────────────────────────────────
*    "  DEMO CORRESPONDING USING KEY
*    " ──────────────────────────────────────────────────────────────

*Metodo FOR inserta un LOOP sobre la tabla fuente con campos que no aparecen en la misma con otro formato, distinto al CORRESPONDING que inserta los datos en el mismo formato.
 " Quiero una tabla con un campo descriptivo combinando airline + flight

*    TYPES: BEGIN OF ty_etiqueta,
*             etiqueta TYPE c LENGTH 10,
*             ruta     TYPE c LENGTH 7, "Define el tipo de ruta.
*           END OF ty_etiqueta.
*
*    DATA lt_etiquetas TYPE TABLE OF ty_etiqueta. "Tabla vacia lista para recibir el molde que hemos creado.
*    lt_etiquetas = VALUE #( FOR v IN  lt_vuelos "Le pedimos que rellene las etiquetas.
*                                   ( etiqueta = |{ v-airline_id }{ v-flight_num }|
*                                     ruta     = |{ v-airport_from }-{ v-airport_to }| ) ).
*
*    out->write( '=== Etiquetas de vuelo ===' ).
*    LOOP AT lt_etiquetas INTO DATA(ls_et).
*      out->write( |{ ls_et-etiqueta }  →  { ls_et-ruta }| ).
*    ENDLOOP.

*Metodo REDUCE construye un unico valor a partir de una tbla, recorre todas las filas para mostrar un unico resultado.
*Ejemplo cogemos la tabla de vuelos y recalculamos todos los precios con SELECT.
*    SELECT FROM /dmo/flight
*        FIELDS SUM( price ) AS total
*        WHERE currency_code = 'EUR'
*        INTO @DATA(lv_total).
*        out->write( lv_total ).
*        if sy-subrc = 0.
*
*
**Ejemplo cogemos la tabla devuelos y recalculamos todos los precios con REDUCE.
*    DATA lv_resultado Type /dmo/flight-price.
*    lv_resultado = REDUCE #( init acumulador = 0 FOR v IN lt_vuelos
*                                next acumulador = acumulador + v-price ).
*    out->write( lv_resultado ).
*    endif.
*
data(lo_connections) = NEW zcl_19_connections( ).
    out->write( lo_connections->get_connections( 'FRA' ) ).
ENDMETHOD.
ENDCLASS.
