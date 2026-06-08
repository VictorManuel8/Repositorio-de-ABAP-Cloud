CLASS zcl_vehiculo_19 DEFINITION
  PUBLIC

  CREATE PUBLIC .

  PUBLIC SECTION.

    DATA: mv_matricula TYPE string,
          mv_marca TYPE string,
          mv_anio_fabricacion TYPE i.

    METHODS:
             CONSTRUCTOR IMPORTING i_matricula TYPE string
                                   i_marca TYPE string
                                   i_anio_fabricacion TYPE i,
             arrancar,
             frenar,
             get_ficha
                RETURNING VALUE(rs_ficha) TYPE string,
             calcular_impuesto
                RETURNING VALUE(rv_importe) TYPE decfloat16.
  PROTECTED SECTION.
    DATA mv_velocidad_actual TYPE i.
  PRIVATE SECTION.
    DATA mv_numero_averias TYPE i.
ENDCLASS.



CLASS ZCL_VEHICULO_19 IMPLEMENTATION.


METHOD constructor.
    mv_matricula = i_matricula.
    mv_marca = i_marca.
    mv_anio_fabricacion = i_anio_fabricacion.
  ENDMETHOD.


  METHOD arrancar.
    mv_velocidad_actual = 0.
  ENDMETHOD.


  METHOD frenar.
    mv_velocidad_actual = 0.
  ENDMETHOD.


  METHOD get_ficha.
    rs_ficha = |Matrícula: { mv_matricula } | &
               |Marca: { mv_marca } | &
               |Año: { mv_anio_fabricacion } | &
               |Velocidad: { mv_velocidad_actual } km/h|.
  ENDMETHOD.


  METHOD calcular_impuesto.
    rv_importe = 0.
  ENDMETHOD.
ENDCLASS.
