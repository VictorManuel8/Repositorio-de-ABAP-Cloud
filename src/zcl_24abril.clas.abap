CLASS zcl_24abril DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
    DATA lt_alumnos_aux TYPE string.
ENDCLASS.



CLASS zcl_24abril IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.

    TYPES: BEGIN OF ty_alumnos, "Cuando queremos crear una tabla con la descripcion de varias personas.
           nombre TYPE string,
           edad TYPE i,
           ciudad TYPE string,
           END OF ty_alumnos.
    DATA ls_alumnos TYPE ty_alumnos.
    DATA lt_alumnos TYPE TABLE OF ty_alumnos.
    DATA lt_alumnos_aux TYPE TABLE OF ty_alumnos.

    ls_alumnos-nombre = 'Juan'.
    ls_alumnos-edad = 23.
    ls_alumnos-ciudad = 'Madrid'.
    APPEND ls_alumnos TO lt_alumnos.

    ls_alumnos-nombre = 'Maria'.
    ls_alumnos-edad = 24.
    ls_alumnos-ciudad = 'Barcelona'.
    APPEND ls_alumnos TO lt_alumnos.

    ls_alumnos-nombre = 'Jorge'.
    ls_alumnos-edad = 25.
    ls_alumnos-ciudad = 'Lisboa'.
    APPEND ls_alumnos TO lt_alumnos.

    LOOP AT lt_alumnos INTO ls_alumnos. "Cuando queremos filtrar por algunos de los datos incorporados, por ejemplo la edad.
        IF ls_alumnos-edad > 25.
            APPEND ls_alumnos TO lt_alumnos_aux.
        ENDIF.
    ENDLOOP.
     out->write( lt_alumnos_aux ).

*calcularme el total del precio de los vuelos, sin tener en cuenta la moneda.

*recuperéis todos los datos.

*y lo hagáis con LOOP.




  ENDMETHOD.

ENDCLASS.
