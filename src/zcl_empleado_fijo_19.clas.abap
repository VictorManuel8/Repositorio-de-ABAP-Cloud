CLASS zcl_empleado_fijo_19 DEFINITION
  PUBLIC
  INHERITING FROM zcl_empleado_19
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    DATA: mv_num_anios TYPE i.

    METHODS:

      constructor
        IMPORTING
          i_nombre       TYPE string
          i_dni          TYPE string
          i_salario_base TYPE i
          i_anyo         TYPE i,

      get_ficha REDEFINITION.

  PROTECTED SECTION.
    METHODS: calcular_salario REDEFINITION.

  PRIVATE SECTION.

ENDCLASS.



CLASS ZCL_EMPLEADO_FIJO_19 IMPLEMENTATION.


  METHOD calcular_salario.

    rv_salario_final = 10000 + ( mv_num_anios * 50 ).

  ENDMETHOD.


  METHOD constructor.
    super->constructor(
            i_nombre = i_nombre
            i_dni = i_dni
            i_salario_base = i_salario_base ).

    mv_num_anios = i_anyo.

  ENDMETHOD.


  METHOD get_ficha.
    DATA(lv_ficha_padre) = super->get_ficha( ).

    rs_ficha = |{ lv_ficha_padre } | &
               |Nº Años: { mv_num_anios } |.

  ENDMETHOD.
ENDCLASS.
