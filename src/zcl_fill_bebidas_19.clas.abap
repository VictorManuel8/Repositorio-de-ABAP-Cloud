CLASS zcl_fill_bebidas_19 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_FILL_BEBIDAS_19 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    DELETE FROM zbebidas_19.
    INSERT zbebidas_19 FROM TABLE @( VALUE #(
      ( codigo = 01 nombre ='Beefeater' tipo ='Ginebra' origen ='Reino Unido' graduacion = 40 precio = 15 )
      ( codigo = 05 nombre ='Barbadillo' tipo ='Vino' origen ='España' graduacion = 12 precio = '4.95' )
      ( codigo = 04 nombre ='Cruzcampo' tipo ='Cerveza' origen ='España' graduacion = '4.5' precio = '1.50' )
      ( codigo = 02 nombre ='Jhonny Walker' tipo ='Whisky' origen ='Escocia' graduacion = 43 precio = 18 )
      ( codigo = 03 nombre ='Barcelo' tipo ='Ron' origen ='Republica Dominicana' graduacion = 42 precio = 15 )
    ) ).
    out->write( 'Datos cargados OK' ).
  ENDMETHOD.
ENDCLASS.
