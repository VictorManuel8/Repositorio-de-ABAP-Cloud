@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Informe de vuelos por aerolínea'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
  serviceQuality: #X,
  sizeCategory: #S,
  dataClass: #MIXED
}

define view entity ZCDS_FLIGHT_REPORT_19
  as select from /dmo/flight as Flight

  -- JOIN con tabla de aerolíneas
  inner join /dmo/carrier as Carrier
    on Flight.carrier_id = Carrier.carrier_id

  -- JOIN con tabla de conexiones
  inner join /dmo/connection as Connection
    on  Flight.carrier_id    = Connection.carrier_id
    and Flight.connection_id = Connection.connection_id

{
  -- ============================================================
  -- CAMPOS CLAVE
  -- ============================================================
  key Flight.carrier_id                         as CarrierId,
  key Flight.connection_id                      as ConnectionId,
  key Flight.flight_date                        as FlightDate,

  -- ============================================================
  -- DATOS DE LA AEROLÍNEA
  -- ============================================================
      Carrier.name                              as CarrierName,

  -- ============================================================
  -- DATOS DE LA CONEXIÓN
  -- ============================================================
      Connection.airport_from_id                   as AirportFrom,
      Connection.airport_to_id                     as AirportTo,
      Connection.departure_time                 as DepartureTime,
      Connection.arrival_time                   as ArrivalTime,

  -- ============================================================
  -- DATOS DEL VUELO
  -- ============================================================
      @Semantics.amount.currencyCode: 'CurrencyCode'
      Flight.price                              as Price,
      Flight.currency_code                      as CurrencyCode,

  -- ============================================================
  -- CAMPOS CALCULADOS: DESCUENTO
  -- precio * 0.80  =>  80% del precio original
  -- ============================================================
  @Semantics.amount.currencyCode: 'CurrencyCode'
  cast( cast( Flight.price as abap.dec(16,2) ) * 8 / 10
      as abap.dec(16,2) )                         as PriceWithDiscount,
  @Semantics.amount.currencyCode: 'CurrencyCode'
  cast( cast( Flight.price as abap.dec(16,2) ) * 2 / 10
      as abap.dec(16,2) )                         as DiscountAmount,

  -- ============================================================
  -- CAMPO CALCULADO: DESCRIPCIÓN DEL TRAYECTO
  -- Concatena aeropuerto origen y destino: "FRA -> JFK"
  -- ============================================================
      concat( concat( Connection.airport_from_id, ' -> ' ),
              Connection.airport_to_id )           as RouteDescription,

  -- ============================================================
  -- EXTRA 1: CATEGORÍA DEL PRECIO
  -- ============================================================
      case
        when Flight.price <  300 then 'BARATO'
        when Flight.price <= 700 then 'MEDIO'
        else                          'CARO'
      end                                       as PriceCategory,

  -- ============================================================
  -- EXTRA 2: TEXTO DE DURACIÓN (HH:MM - HH:MM)
  -- ============================================================
      concat( concat( concat( cast( Connection.departure_time as abap.char(8) ),
                               ' - ' ),
                       cast( Connection.arrival_time as abap.char(8) ) ),
              '' )                              as FlightTimeInfo

}

-- ============================================================
-- FILTROS: precio > 0 y moneda informada
-- ============================================================
where Flight.price        > 0
  and Flight.currency_code <> ''
