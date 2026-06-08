@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Vista base RAP bebidas de Victor'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_BEBIDAS_19 as select from zbebidas_19
{
   key codigo     as Codigo,
       nombre     as Nombre,
       tipo       as Tipo,
       origen     as Origen,
       graduacion as Graduacion,
       precio     as Precio
       
    
}
