@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'View Paseador'
@Metadata.ignorePropagatedAnnotations: true

define view entity ZI_DW_PASEADOR_19
  as select from zdw_paseador
{
  key id_paseador,
      nombre,
      apellidos,
      telefono,
      email,
      zona_cobertura,
      tarifa_hora,
      disponible
}
