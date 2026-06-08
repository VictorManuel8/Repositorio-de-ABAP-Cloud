//@AbapCatalog.viewEnhancementCategory: [#NONE]
//@AccessControl.authorizationCheck: #NOT_REQUIRED
//@EndUserText.label: 'Interface View Servicios'
//@Metadata.ignorePropagatedAnnotations: true
//@Metadata.allowExtensions: true
//define view entity ZC_DW_SERVICIO_DETALLE_19
//  as select from zdw_servicio as Servicio
//
//  join zdw_paseador as Paseador
//    on Paseador.id_paseador = Servicio.id_paseador
//
//  join zdw_perro as Perro
//    on Perro.id_perro = Servicio.id_perro
//
//  join zdw_dueno as Dueno
//    on Dueno.id_dueno = Perro.id_dueno
//
//  left outer join zdw_valoracion as Valoracion
//    on Valoracion.id_servicio = Servicio.id_servicio
//{
//  key Servicio.id_servicio,
//      Paseador.nombre        as nombre_paseador,
//      Perro.nombre           as nombre_perro,
//      Servicio.tipo_servicio as tipo_servicio,
//      Dueno.nombre           as nombre_dueno,
//      Valoracion.puntuacion  as valoracion
//}
//@AbapCatalog.viewEnhancementCategory: [#NONE]
//@AccessControl.authorizationCheck: #NOT_REQUIRED
//@EndUserText.label: 'Consumption View Servicios'
//@Metadata.ignorePropagatedAnnotations: true
//@Metadata.allowExtensions: true
//
//define root view entity ZC_DW_SERVICIO_DETALLE_19
//  provider contract transactional_query
//  as projection on ZI_DW_SERVICIO_DETALLE_19
//{
//  key id_servicio,
//      nombre_paseador,
//      nombre_perro,
//      tipo_servicio,
//      nombre_dueno,
//      valoracion
//}
@EndUserText.label: 'Consumption View Servicios'
@Metadata.allowExtensions: true

define root view entity ZC_DW_SERVICIO_DETALLE_19
  provider contract transactional_query
  as projection on ZI_DW_SERVICIO_DETALLE_19
{
  key id_servicio,
      id_paseador,
      id_perro,
      tipo_servicio,
      estado,
      precio_total,
      nombre_paseador,
      nombre_perro,
      nombre_dueno,
      telefono_dueno,
      id_dueno,
      valoracion,
      _Paseador,
      _Perro,
      _Valoracion
}

