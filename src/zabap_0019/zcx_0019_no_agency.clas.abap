CLASS zcx_0019_no_agency DEFINITION
  PUBLIC
  INHERITING FROM cx_static_check
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_t100_message.
    INTERFACES if_t100_dyn_msg.

    CONSTANTS:
      BEGIN OF agency_not_found,
        msgid TYPE symsgid      VALUE 'ZC_ABAPD',
        msgno TYPE symsgno      VALUE '002',
        attr1 TYPE scx_attrname VALUE 'AGENCY_ID',
        attr2 TYPE scx_attrname VALUE '',
        attr3 TYPE scx_attrname VALUE '',
        attr4 TYPE scx_attrname VALUE '',
      END OF agency_not_found.

    DATA agency_id TYPE /dmo/agency_id.

    METHODS constructor
      IMPORTING
        textid   LIKE if_t100_message=>t100key OPTIONAL
        previous LIKE previous OPTIONAL
        agency_id TYPE /dmo/agency_id OPTIONAL.

ENDCLASS.

CLASS zcx_0019_no_agency IMPLEMENTATION.

  METHOD constructor ##ADT_SUPPRESS_GENERATION.
    super->constructor( previous = previous ).

    CLEAR me->textid.
    IF textid IS INITIAL.
      if_t100_message~t100key = agency_not_found.
    ELSE.
      if_t100_message~t100key = textid.
    ENDIF.

    me->agency_id = agency_id.
  ENDMETHOD.

ENDCLASS.
