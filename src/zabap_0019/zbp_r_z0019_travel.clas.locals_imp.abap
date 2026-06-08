CLASS LHC_ZR_Z0019_TRAVEL DEFINITION INHERITING FROM CL_ABAP_BEHAVIOR_HANDLER.
  PRIVATE SECTION.
    METHODS:
      GET_GLOBAL_AUTHORIZATIONS FOR GLOBAL AUTHORIZATION
        IMPORTING
           REQUEST requested_authorizations FOR ZrZ0019Travel
        RESULT result,
      setInitialStatus FOR DETERMINE ON SAVE
            IMPORTING keys FOR ZrZ0019Travel~setInitialStatus.
ENDCLASS.

CLASS LHC_ZR_Z0019_TRAVEL IMPLEMENTATION.
  METHOD GET_GLOBAL_AUTHORIZATIONS.
  ENDMETHOD.
*  METHOD setInitialStatus.
*
*    READ ENTITIES OF Travel IN LOCAL MODE
*      ENTITY Travel
*        FIELDS ( Status ) WITH CORRESPONDING #( keys )
*      RESULT DATA(travels).
*
*
*    MODIFY ENTITIES OF Travel IN LOCAL MODE
*      ENTITY Travel
*        UPDATE FIELDS ( Status )
*        WITH VALUE #( FOR travel IN travels ( %tky   = travel-%tky
*                                               Status = 'N' ) )
*      REPORTED DATA(update_reported).
*
*    reported = CORRESPONDING #( DEEP update_reported ).
*  ENDMETHOD.
METHOD setInitialStatus.
    " 1. Leer los viajes (Usando el nombre técnico ZR_Z0019_TRAVEL)
    READ ENTITIES OF ZR_Z0019_TRAVEL IN LOCAL MODE
      ENTITY ZR_Z0019_TRAVEL
        FIELDS ( Status ) WITH CORRESPONDING #( keys )
      RESULT DATA(lt_travel_data).

    " 2. Eliminar los que ya tienen estado
    DELETE lt_travel_data WHERE Status IS NOT INITIAL.
    IF lt_travel_data IS INITIAL. RETURN. ENDIF.

    " 3. Asignar estado 'N'
    MODIFY ENTITIES OF ZR_Z0019_TRAVEL IN LOCAL MODE
      ENTITY ZR_Z0019_TRAVEL
        UPDATE FIELDS ( Status )
        WITH VALUE #( FOR ls_travel IN lt_travel_data (
                           %tky   = ls_travel-%tky
                           Status = 'N' ) )
      REPORTED DATA(lt_reported).

    " 4. Mapear mensajes
    reported = CORRESPONDING #( DEEP lt_reported ).
  ENDMETHOD.

ENDCLASS.
