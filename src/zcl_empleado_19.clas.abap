CLASS zcl_empleado_19 DEFINITION
  PUBLIC

  CREATE PUBLIC .

  PUBLIC SECTION.




    DATA:mv_nombre       TYPE string,
         mv_dni          TYPE string,
         mv_salario_base TYPE i.

    METHODS:
      constructor IMPORTING i_nombre       TYPE string
                            i_dni          TYPE string
                            i_salario_base TYPE i,
      get_ficha
        RETURNING VALUE(rs_ficha) TYPE string,
      get_salario
        RETURNING VALUE(rv_salario) TYPE decfloat16.


  PROTECTED SECTION.
    DATA:
            mv_salario_bruto TYPE decfloat16.
    METHODS:
      calcular_salario
        RETURNING VALUE(rv_salario_final) TYPE decfloat16.

  PRIVATE SECTION.

ENDCLASS.



CLASS ZCL_EMPLEADO_19 IMPLEMENTATION.


  METHOD calcular_salario.
    rv_salario_final = mv_salario_base.
  ENDMETHOD.


  METHOD constructor.
  mv_nombre       = i_nombre.
  mv_dni          = i_dni.
  mv_salario_base = i_salario_base.
ENDMETHOD.


  METHOD get_ficha.
    rs_ficha = | 'El empleado' { mv_nombre } 'con DNI' { mv_dni } 'tiene un salario de' { mv_salario_base }|.
  ENDMETHOD.


  METHOD get_salario.
    rv_salario = calcular_salario( ).
  ENDMETHOD.
ENDCLASS.
