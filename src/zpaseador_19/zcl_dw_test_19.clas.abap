CLASS zcl_dw_test_19 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_DW_TEST_19 IMPLEMENTATION.


METHOD if_oo_adt_classrun~main.
MODIFY zdw_dueno FROM TABLE @( VALUE #(
  ( client = sy-mandt  id_dueno = '000001'
    nombre = 'Carlos'   apellidos = 'García López'
    telefono = '600111222'  email = 'carlos@email.com'
    direccion = 'Calle Mayor 1, Sevilla' )
  ( client = sy-mandt  id_dueno = '000002'
    nombre = 'María'    apellidos = 'Fernández Ruiz'
    telefono = '611222333'  email = 'maria@email.com'
    direccion = 'Avenida Sur 45, Sevilla' )
  ( client = sy-mandt  id_dueno = '000003'
    nombre = 'Pedro'    apellidos = 'Martínez Sánchez'
    telefono = '622333444'  email = 'pedro@email.com'
    direccion = 'Plaza España 3, Sevilla' )
  ( client = sy-mandt  id_dueno = '000004'
    nombre = 'Laura'    apellidos = 'Jiménez Mora'
    telefono = '633444555'  email = 'laura@email.com'
    direccion = 'Calle Betis 12, Sevilla' )
  ( client = sy-mandt  id_dueno = '000005'
    nombre = 'Javier'   apellidos = 'Navarro Gil'
    telefono = '644555666'  email = 'javier@email.com'
    direccion = 'Calle Sierpes 8, Sevilla' )
) ).
out->write( |Dueños: { sy-dbcnt }| ).

" ---------------------------------------------------------------
" PERROS
" ---------------------------------------------------------------
MODIFY zdw_perro FROM TABLE @( VALUE #(
  ( client = sy-mandt  id_perro = '000001'
    nombre = 'Rex'      raza = 'Pastor Alemán'
    tamano = 'G'        fecha_nacimiento = '20200315'
    notas_medicas = 'Alérgico a la penicilina'
    id_dueno = '000001' )
  ( client = sy-mandt  id_perro = '000002'
    nombre = 'Luna'     raza = 'Labrador'
    tamano = 'G'        fecha_nacimiento = '20210608'
    notas_medicas = 'Sin alergias conocidas'
    id_dueno = '000001' )
  ( client = sy-mandt  id_perro = '000003'
    nombre = 'Coco'     raza = 'Chihuahua'
    tamano = 'P'        fecha_nacimiento = '20190920'
    notas_medicas = 'Revisión cardíaca anual'
    id_dueno = '000002' )
  ( client = sy-mandt  id_perro = '000004'
    nombre = 'Toby'     raza = 'Beagle'
    tamano = 'M'        fecha_nacimiento = '20220101'
    notas_medicas = ''
    id_dueno = '000003' )
  ( client = sy-mandt  id_perro = '000005'
    nombre = 'Nala'     raza = 'Golden Retriever'
    tamano = 'G'        fecha_nacimiento = '20230210'
    notas_medicas = 'Sin alergias conocidas'
    id_dueno = '000004' )
  ( client = sy-mandt  id_perro = '000006'
    nombre = 'Rocky'    raza = 'Bulldog Francés'
    tamano = 'P'        fecha_nacimiento = '20211105'
    notas_medicas = 'Problemas respiratorios leves'
    id_dueno = '000005' )
) ).
out->write( |Perros: { sy-dbcnt }| ).

" ---------------------------------------------------------------
" PASEADORES
" ---------------------------------------------------------------
MODIFY zdw_paseador FROM TABLE @( VALUE #(
  ( client = sy-mandt  id_paseador = '000001'
    nombre = 'Ana'      apellidos = 'Romero Díaz'
    telefono = '633444555'  email = 'ana@paseos.com'
    zona_cobertura = 'Triana, Nervión'
    tarifa_hora = '12.50'   disponible = 'X' )
  ( client = sy-mandt  id_paseador = '000002'
    nombre = 'Luis'     apellidos = 'Torres Vega'
    telefono = '644555666'  email = 'luis@paseos.com'
    zona_cobertura = 'Macarena, Alameda'
    tarifa_hora = '10.00'   disponible = 'X' )
  ( client = sy-mandt  id_paseador = '000003'
    nombre = 'Sara'     apellidos = 'Molina Reyes'
    telefono = '655666777'  email = 'sara@paseos.com'
    zona_cobertura = 'Los Remedios, Bellavista'
    tarifa_hora = '15.00'   disponible = ' ' )
) ).
out->write( |Paseadores: { sy-dbcnt }| ).

" ---------------------------------------------------------------
" SERVICIOS
" ---------------------------------------------------------------
MODIFY zdw_servicio FROM TABLE @( VALUE #(
  ( client = sy-mandt  id_servicio = '00000001'
    id_paseador = '000001'  id_perro = '000001'
    fecha_inicio = '20260501'  hora_inicio = '090000'
    fecha_fin    = '20260501'  hora_fin    = '100000'
    estado = 'CO'  tipo_servicio = 'PA'
    precio_total = '12.50'
    observaciones = 'Paseo por el parque sin incidencias' )
  ( client = sy-mandt  id_servicio = '00000002'
    id_paseador = '000001'  id_perro = '000002'
    fecha_inicio = '20260502'  hora_inicio = '100000'
    fecha_fin    = '20260502'  hora_fin    = '110000'
    estado = 'CO'  tipo_servicio = 'PA'
    precio_total = '12.50'
    observaciones = '' )
  ( client = sy-mandt  id_servicio = '00000003'
    id_paseador = '000002'  id_perro = '000003'
    fecha_inicio = '20260503'  hora_inicio = '080000'
    fecha_fin    = '20260503'  hora_fin    = '090000'
    estado = 'AC'  tipo_servicio = 'PA'
    precio_total = '10.00'
    observaciones = 'Perro nervioso, evitar perros grandes' )
  ( client = sy-mandt  id_servicio = '00000004'
    id_paseador = '000002'  id_perro = '000004'
    fecha_inicio = '20260510'  hora_inicio = '170000'
    fecha_fin    = '20260510'  hora_fin    = '180000'
    estado = 'PE'  tipo_servicio = 'PA'
    precio_total = '10.00'
    observaciones = '' )
  ( client = sy-mandt  id_servicio = '00000005'
    id_paseador = '000001'  id_perro = '000001'
    fecha_inicio = '20260501'  hora_inicio = '090000'
    fecha_fin    = '20260503'  hora_fin    = '090000'
    estado = 'CO'  tipo_servicio = 'GU'
    precio_total = '75.00'
    observaciones = 'Guardería fin de semana' )
  ( client = sy-mandt  id_servicio = '00000006'
    id_paseador = '000003'  id_perro = '000005'
    fecha_inicio = '20260511'  hora_inicio = '090000'
    fecha_fin    = '20260511'  hora_fin    = '100000'
    estado = 'CO'  tipo_servicio = 'PA'
    precio_total = '15.00'
    observaciones = 'Paseo matutino por Triana' )
  ( client = sy-mandt  id_servicio = '00000007'
    id_paseador = '000002'  id_perro = '000006'
    fecha_inicio = '20260512'  hora_inicio = '110000'
    fecha_fin    = '20260512'  hora_fin    = '120000'
    estado = 'CO'  tipo_servicio = 'PA'
    precio_total = '10.00'
    observaciones = 'Paseo tranquilo, ritmo lento por el bulldog' )
) ).
out->write( |Servicios: { sy-dbcnt }| ).

" ---------------------------------------------------------------
" VALORACIONES
" ---------------------------------------------------------------
MODIFY zdw_valoracion FROM TABLE @( VALUE #(
  ( client = sy-mandt  id_valoracion = '00000001'
    id_servicio = '00000001'
    puntuacion = 5
    comentario = 'Excelente servicio, muy puntual'
    fecha = '20260501' )
  ( client = sy-mandt  id_valoracion = '00000002'
    id_servicio = '00000002'
    puntuacion = 4
    comentario = 'Muy bien, repetiré'
    fecha = '20260502' )
  ( client = sy-mandt  id_valoracion = '00000003'
    id_servicio = '00000005'
    puntuacion = 5
    comentario = 'La guardería perfecta, el perro volvió feliz'
    fecha = '20260503' )
  ( client = sy-mandt  id_valoracion = '00000004'
    id_servicio = '00000006'
    puntuacion = 5
    comentario = 'Sara es fantástica, Nala llegó encantada'
    fecha = '20260511' )
  ( client = sy-mandt  id_valoracion = '00000005'
    id_servicio = '00000007'
    puntuacion = 4
    comentario = 'Buen trato con Rocky, supo adaptarse a su ritmo'
    fecha = '20260512' )
) ).
out->write( |Valoraciones: { sy-dbcnt }| ).
ENDMETHOD.
ENDCLASS.
