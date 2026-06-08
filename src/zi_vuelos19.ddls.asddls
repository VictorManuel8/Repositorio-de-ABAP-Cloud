@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Ejercicio CDS View Entity'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_VUELOS19 as select from /dmo/flight as Flight
{
    key Flight.carrier_id     as CarrierId,
    key Flight.connection_id  as ConnectionId,
    key Flight.flight_date    as FlightDate,
    
    @Semantics.amount.currencyCode: 'CurrencyCode'
    Flight.price              as Price,
    Flight.currency_code      as CurrencyCode,
    Flight.plane_type_id      as PlaneTypeId
}
