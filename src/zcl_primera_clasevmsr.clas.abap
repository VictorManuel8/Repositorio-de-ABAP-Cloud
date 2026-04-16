CLASS zcl_primera_clasevmsr DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_primera_clasevmsr IMPLEMENTATION.



  METHOD if_oo_adt_classrun~main.
  OUT->write(  'Hello Victor' ).

  ENDMETHOD.
ENDCLASS.
