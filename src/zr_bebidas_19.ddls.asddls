@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
//@ObjectModel.sapObjectNodeType.name: 'ZR_BEBIDAS_19'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_BEBIDAS_19
  as select from zbebidas_19
{
  key codigo as Codigo,
  nombre as Nombre,
  tipo as Tipo,
  origen as Origen,
  graduacion as Graduacion,
  precio as Precio,
  @Semantics.user.createdBy: true
  created_by as CreatedBy,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed_at as LocalLastChangedAt,
  @Semantics.systemDateTime.lastChangedAt: true
  last_changed_at as LastChangedAt,
  @Semantics.user.lastChangedBy: true
  last_changed_by as LastChangedBy
}
