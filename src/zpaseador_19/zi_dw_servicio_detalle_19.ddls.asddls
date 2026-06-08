//@AbapCatalog.viewEnhancementCategory: [#NONE]
//@AccessControl.authorizationCheck: #NOT_REQUIRED
//@EndUserText.label: 'Interface View Servicios'
//@Metadata.ignorePropagatedAnnotations: true
//
//define view entity ZI_DW_SERVICIO_DETALLE_19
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
//@EndUserText.label: 'Interface View Servicios'
//@Metadata.ignorePropagatedAnnotations: true
//
//define root view entity ZI_DW_SERVICIO_DETALLE_19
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

@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View Servicios'
@Metadata.ignorePropagatedAnnotations: true

define root view entity ZI_DW_SERVICIO_DETALLE_19
  as select from zdw_servicio as Servicio

  join zdw_paseador as Paseador
    on Paseador.id_paseador = Servicio.id_paseador

  join zdw_perro as Perro
    on Perro.id_perro = Servicio.id_perro

  join zdw_dueno as Dueno
    on Dueno.id_dueno = Perro.id_dueno

  left outer join zdw_valoracion as Valoracion
    on Valoracion.id_servicio = Servicio.id_servicio

association [1..1] to ZI_DW_PASEADOR_19 as _Paseador
    on _Paseador.id_paseador = Servicio.id_paseador

association [1..1] to ZI_DW_PERRO_19 as _Perro
    on _Perro.id_perro = Servicio.id_perro

  association [0..1] to zdw_valoracion as _Valoracion
    on _Valoracion.id_servicio = Servicio.id_servicio
{
  key Servicio.id_servicio,
      Servicio.id_paseador,
      Servicio.id_perro,
      Servicio.tipo_servicio,
      Servicio.estado,
      Servicio.precio_total,
      Paseador.nombre        as nombre_paseador,
      Perro.nombre           as nombre_perro,
      Dueno.nombre           as nombre_dueno,
      Dueno.telefono         as telefono_dueno,
      Perro.id_dueno         as id_dueno,
      Valoracion.puntuacion  as valoracion,
      _Paseador,
      _Perro,
      _Valoracion
}
