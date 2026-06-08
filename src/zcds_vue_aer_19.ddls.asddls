//@AbapCatalog.sqlViewName: 'ZCDS_VUE_AER_19'
//@AbapCatalog.compiler.compareFilter: true
//@AccessControl.authorizationCheck: #NOT_REQUIRED
//@EndUserText.label: 'Vista vuelos con nombre de aerolínea'
//
//define view ZCDS_VUE_AER_0019
//  as select from /dmo/flight as vuelo
//
//  left outer join /dmo/carrier as aerolinea
//    on vuelo.carrier_id = aerolinea.carrier_id
//
//{
//  case
//    when aerolinea.name = ' '
//    then vuelo.carrier_id
//    else aerolinea.name
//  end                        as airline_name,
//
//  vuelo.connection_id,
//  vuelo.flight_date,
//  vuelo.price,
//  vuelo.currency_code,
//
//  cast( vuelo.price * cast( 8 as abap.curr(16,2) ) as abap.curr(16,2) ) as price_with_discount
//}
//@AbapCatalog.sqlViewName: 'ZCDS_VUE_AER_19'
//@AbapCatalog.compiler.compareFilter: true
//@AccessControl.authorizationCheck: #NOT_REQUIRED
//@EndUserText.label: 'Vista vuelos con nombre de aerolínea'
//
//define view ZCDS_VUE_AER_0019
//  as select from /dmo/flight as vuelo
//
//  left outer join /dmo/carrier as aerolinea
//    on vuelo.carrier_id = aerolinea.carrier_id
//
//{
//case
//        when aerolinea.name = ' '
//        then vuelo.carrier_id
//        else aerolinea.name
//      end                        as aerolinea,
//
//      vuelo.connection_id        as conexion,
//
//      vuelo.flight_date          as fecha_vuelo,
//
//      vuelo.price                as precio,
//
//      vuelo.currency_code        as moneda,
//
//      @Semantics.amount.currencyCode: 'moneda'
//      cast( vuelo.price * cast( 8 as abap.curr(16,2) ) as abap.curr(16,2) ) as precio_con_descuento
//}
//@AbapCatalog.sqlViewName: 'ZCDS_VUE_AER_19'
//@AbapCatalog.compiler.compareFilter: true
//@AccessControl.authorizationCheck: #NOT_REQUIRED
//@EndUserText.label: 'Media de precios por moneda'
//
//define view ZCDS_VUE_AER_0019
//  as select from /dmo/flight as vuelo
//
//{
//      @EndUserText.label: 'Moneda'
//      vuelo.currency_code        as Moneda,
//
//      @EndUserText.label: 'Media de precio por moneda'
//      @Semantics.amount.currencyCode: 'Moneda'
//      avg( vuelo.price as abap.curr(16,2) ) as Media_precio_moneda
//
//}
//group by
//  vuelo.currency_code
@AbapCatalog.sqlViewName: 'ZCDS_VUE_AER_19'
@AbapCatalog.compiler.compareFilter: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Estadísticas de precios por aerolínea'

define view ZCDS_VUE_AER_0019
  as select from /dmo/flight as vuelo

  left outer join /dmo/carrier as aerolinea
    on vuelo.carrier_id = aerolinea.carrier_id

{
      @EndUserText.label: 'Aerolínea'
      case
        when aerolinea.name = ' '
        then vuelo.carrier_id
        else aerolinea.name
      end                             as aerolinea,

      @EndUserText.label: 'Moneda'
      vuelo.currency_code             as moneda,

      @EndUserText.label: 'Número de vuelos'
      count( * )                      as numero_vuelos,
      
      @EndUserText.label: 'Media de precio'
      @Semantics.amount.currencyCode: 'moneda'
      avg( vuelo.price as abap.curr(16,2) ) as media_precio,

      @EndUserText.label: 'Suma total'
      @Semantics.amount.currencyCode: 'moneda'
      sum( vuelo.price )              as suma_total,

      @EndUserText.label: 'Precio mínimo'
      @Semantics.amount.currencyCode: 'moneda'
      min( vuelo.price )              as precio_minimo,

      @EndUserText.label: 'Precio máximo'
      @Semantics.amount.currencyCode: 'moneda'
      max( vuelo.price )              as precio_maximo

}
group by
  vuelo.carrier_id,
  aerolinea.name,
  vuelo.currency_code
