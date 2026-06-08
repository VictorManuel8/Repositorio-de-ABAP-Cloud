@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZPROFESIONAL_19'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_PROFESIONAL_19
  as select from ZPROFESIONAL_19
{
  key id as ID,
  nombre as Nombre,
  profesion as Profesion,
  salario as Salario,
  isactive as Isactive,
  @Semantics.user.createdBy: true
  createdby as Createdby,
  @Semantics.systemDateTime.createdAt: true
  createdat as Createdat,
  @Semantics.user.lastChangedBy: true
  lastchangedby as Lastchangedby,
  @Semantics.systemDateTime.lastChangedAt: true
  lastchangedat as Lastchangedat,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  locallastchangedat as Locallastchangedat
}
