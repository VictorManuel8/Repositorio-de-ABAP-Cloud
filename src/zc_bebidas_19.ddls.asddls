@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Vista consumo RAP Bebidas Victor'
@UI.headerInfo.typeName: 'Bebida'
@UI.headerInfo.typeNamePlural: 'Bebidas'
@UI.createHidden: false
@UI.updateHidden: false
@Metadata.allowExtensions: true
define root view entity ZC_BEBIDAS_19 provider contract transactional_query
  as projection on ZI_BEBIDAS_19
{
   @UI.selectionField: [{ position: 10 }]
  @UI.lineItem: [{ position: 10, label: 'Codigo' }]
  @UI.identification: [{ position: 10, label: 'Codigo' }]
  key Codigo,

  @UI.selectionField: [{ position: 20 }]
  @UI.lineItem: [{ position: 20, label: 'Nombre' }]
  @UI.identification: [{ position: 20, label: 'Nombre' }]
      Nombre,

  @UI.selectionField: [{ position: 30 }]
  @UI.lineItem: [{ position: 30, label: 'Tipo' }]
  @UI.identification: [{ position: 30, label: 'Tipo' }]
      Tipo,

  @UI.lineItem: [{ position: 40, label: 'Origen' }]
  @UI.identification: [{ position: 40, label: 'Origen' }]
      Origen,

  @UI.lineItem: [{ position: 50, label: 'Graduacion' }]
  @UI.identification: [{ position: 50, label: 'Graduacion' }]
      Graduacion,
      
      @UI.lineItem: [{ position: 50, label: 'Precio' }]
  @UI.identification: [{ position: 50, label: 'Precio' }]
      Precio 
}
