*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
CLASS zcl_demo_cuenta_vmsr DEFINITION.

  PUBLIC SECTION.

    " Definición de atributos
    DATA:
      titular TYPE string,
      saldo   TYPE i.

    " Definición de métodos
    METHODS:

      constructor
        IMPORTING i_titular TYPE string
                  i_saldo   TYPE i,

      get_titular EXPORTING o_titular TYPE string,
      get_saldo EXPORTING o_saldo TYPE i,

      set_titular IMPORTING i_titular TYPE string,

      ingresar IMPORTING i_cantidad TYPE i,
      retirar IMPORTING i_cantidad TYPE i
              EXPORTING o_valido   TYPE abap_bool.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.

CLASS zcl_demo_cuenta_vmsr IMPLEMENTATION.

  METHOD constructor.
    titular = i_titular.
    saldo = i_saldo.      " Atributo = Parámetro
  ENDMETHOD.

  METHOD get_titular.
    " parámetro = atributo
    o_titular = titular.
  ENDMETHOD.

  METHOD get_saldo.
    o_saldo = saldo.
  ENDMETHOD.

  METHOD set_titular.
    " atributo = parámetro
    titular = i_titular.
  ENDMETHOD.

  METHOD ingresar.
    saldo = saldo + i_cantidad.
  ENDMETHOD.

  METHOD retirar.
    IF  saldo >= i_cantidad.
      saldo = saldo - i_cantidad.
    ELSE.
      o_valido = abap_false.
    ENDIF.
  ENDMETHOD.

ENDCLASS.
CLASS zcl_demo_cuenta_00 DEFINITION.

  PUBLIC SECTION.
    DATA:
      titular TYPE string,
      saldo   TYPE i.
    METHODS:

      constructor IMPORTING i_titular TYPE string
                            i_saldo   TYPE i,

      get_titular EXPORTING o_titular TYPE string,
      get_saldo EXPORTING o_saldo TYPE i,

      set_titular IMPORTING i_titular TYPE string,

      ingresar IMPORTING i_cantidad TYPE i,
      retirar IMPORTING i_cantidad TYPE i
              EXPORTING o_valido   TYPE abap_bool.

  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.



CLASS zcl_demo_cuenta_00 IMPLEMENTATION.

METHOD constructor.
    me->titular = i_titular.
    me->saldo   = i_saldo.
ENDMETHOD.

  METHOD get_titular.
    o_titular = me->titular. "Parametro = Atributos.
  ENDMETHOD.

  METHOD set_titular.
    titular = i_titular. "Atributos = Parametros.
  ENDMETHOD.

  METHOD get_saldo.
    o_saldo = me->saldo.
  ENDMETHOD.

  METHOD ingresar.
    me->saldo = me->saldo + i_cantidad.
  ENDMETHOD.

  METHOD retirar.
    IF saldo >= i_cantidad.
      me->saldo = me->saldo - i_cantidad.
    ELSE.
      o_valido = abap_false.
    ENDIF.
  ENDMETHOD.

ENDCLASS.
