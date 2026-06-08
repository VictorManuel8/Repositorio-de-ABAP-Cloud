CLASS zcl_calc_main_19 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun .


  PROTECTED SECTION.


  PRIVATE SECTION.



ENDCLASS.



CLASS ZCL_CALC_MAIN_19 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.



    DATA lv_propietario TYPE string.
    DATA lv_valor TYPE i.


    " 🔹 PRIMERA OPERACIÓN

    DATA(lo_calculo1) = NEW zcl_calculadora_03(
                        i_valor = 0
                        i_propietario   = 'VMSR'
                      ).

    lo_calculo1->sumar( i_valor = 10 ).

    lo_calculo1->get_valor(
      IMPORTING o_valor = lv_valor
    ).


    lo_calculo1->get_propietario(
      IMPORTING
            o_propietario = lv_propietario
        ).

*    lo_calculo1->sumar( EXPORTING i_valor = lv_valor ).
    out->write(  | Calculadora de { lv_propietario } / Pantalla {  lv_valor }| ).
    out->write(  '---------------------------------------------' ).

    " 🔹 SEGUNDA OPERACIÓN

    lo_calculo1->restar( i_valor = 2 ).


    lo_calculo1->get_valor(
      IMPORTING o_valor = lv_valor
    ).


    lo_calculo1->get_propietario(
      IMPORTING
            o_propietario = lv_propietario
        ).


    out->write(  | Calculadora de { lv_propietario } / Pantalla {  lv_valor }| ).
    out->write(  '---------------------------------------------' ).


    " 🔹 TERCERA OPERACIÓN

    lo_calculo1->multiplicar( i_valor = 2 ).


    lo_calculo1->get_valor(
      IMPORTING o_valor = lv_valor
    ).


    lo_calculo1->get_propietario(
      IMPORTING
            o_propietario = lv_propietario
        ).


    out->write(  | Calculadora de { lv_propietario } / Pantalla {  lv_valor }| ).
    out->write(  '---------------------------------------------' ).

    " 🔹 CUARTA OPERACIÓN

    DATA lv_error TYPE abap_bool.

    lo_calculo1->dividir(
      EXPORTING i_valor = 4
      IMPORTING o_error = lv_error
    ).

    IF lv_error = abap_true.
      out->write( 'No se puede dividir entre 0' ).
    ENDIF.

    lo_calculo1->get_valor(
      IMPORTING o_valor = lv_valor
    ).

    lo_calculo1->get_propietario(
      IMPORTING o_propietario = lv_propietario
    ).

    out->write(
      | Calculadora de { lv_propietario } / Pantalla { lv_valor }|
    ).

    out->write( '---------------------------------------------' ).
  ENDMETHOD.
ENDCLASS.
