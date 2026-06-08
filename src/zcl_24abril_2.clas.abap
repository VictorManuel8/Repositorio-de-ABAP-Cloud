CLASS zcl_24abril_2 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_24ABRIL_2 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  TYPES: BEGIN OF ty_jugador,
    nombre TYPE string,
    equipo TYPE string,
    posicion TYPE string,
    edad TYPE i,
    goles TYPE i,
   END OF ty_jugador.

  DATA ls_jugador TYPE ty_jugador.
  DATA lt_jugadores TYPE TABLE OF ty_jugador.

  ls_jugador-nombre = 'Yassine Bounou'.
  ls_jugador-equipo = 'Sevilla'.
  ls_jugador-posicion = 'Delantero'.
  ls_jugador-edad = 34.
  ls_jugador-goles = 1.
  APPEND ls_jugador TO lt_jugadores.

  ls_jugador-nombre = 'Sergio Ramos'.
  ls_jugador-equipo = 'Sevilla'.
  ls_jugador-posicion = 'Defensa'.
  ls_jugador-edad = 38.
  ls_jugador-goles = 5.
  APPEND ls_jugador TO lt_jugadores.

  ls_jugador-nombre = 'Loic Bade'.
  ls_jugador-equipo = 'Sevilla'.
  ls_jugador-posicion = 'Defensa'.
  ls_jugador-edad = 24.
  ls_jugador-goles = 2.
  APPEND ls_jugador TO lt_jugadores.

  ls_jugador-nombre = 'Marcos Acuna'.
  ls_jugador-equipo = 'Sevilla'.
  ls_jugador-posicion = 'Defensa'.
  ls_jugador-edad = 32.
  ls_jugador-goles = 3.
  APPEND ls_jugador TO lt_jugadores.

  ls_jugador-nombre = 'Jesus Navas'.
  ls_jugador-equipo = 'Sevilla'.
  ls_jugador-posicion = 'Centrocampista'.
  ls_jugador-edad = 38.
  ls_jugador-goles = 2.
  APPEND ls_jugador TO lt_jugadores.

  ls_jugador-nombre = 'Ivan Rakitic'.
  ls_jugador-equipo = 'Sevilla'.
  ls_jugador-posicion = 'Centrocampista'.
  ls_jugador-edad = 36.
  ls_jugador-goles = 8.
  APPEND ls_jugador TO lt_jugadores.

  ls_jugador-nombre = 'Suso'.
  ls_jugador-equipo = 'Sevilla'.
  ls_jugador-posicion = 'Centrocampista'.
  ls_jugador-edad = 31.
  ls_jugador-goles = 1.
  APPEND ls_jugador TO lt_jugadores.

  ls_jugador-nombre = 'Mario Kempes'.
  ls_jugador-equipo = 'Sevilla'.
  ls_jugador-posicion = 'Delantero'.
  ls_jugador-edad = 34.
  ls_jugador-goles = 5.
  APPEND ls_jugador TO lt_jugadores.


  ls_jugador-nombre = 'Lucas Ocampos'.
  ls_jugador-equipo = 'Sevilla'.
  ls_jugador-posicion = 'Extremo'.
  ls_jugador-edad = 30.
  ls_jugador-goles = 5.
  APPEND ls_jugador TO lt_jugadores.

  ls_jugador-nombre = 'Youssef En-Nesyri'.
  ls_jugador-equipo = 'Sevilla'.
  ls_jugador-posicion = 'Delantero'.
  ls_jugador-edad = 27.
  ls_jugador-goles = 25.
  APPEND ls_jugador TO lt_jugadores.

  out->write( lt_jugadores ).
  out->write( '------------------------------' ).


SELECT * FROM /dmo/agency INTO TABLE @DATA(lt_agencias).
    IF sy-subrc = 0.
        LOOP AT lt_agencias INTO DATA(ls_agencia) WHERE country_code = 'DE'.
            .
            DATA(lv_cont) = sy-index.

        out->write( ls_agencia ).
        out->write( '----------------------' ).
  ENDLOOP.
        out->write( lt_agencias ).
ENDIF.






  ENDMETHOD.
ENDCLASS.
