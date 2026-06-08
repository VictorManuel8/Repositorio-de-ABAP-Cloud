@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'View Perro'
@Metadata.ignorePropagatedAnnotations: true

define view entity ZI_DW_PERRO_19
  as select from zdw_perro
{
  key id_perro,
      nombre,
      raza,
      tamano,
      fecha_nacimiento,
      id_dueno
}
