*CLASS zbp_dw_servicio_detalle_19 DEFINITION
*  PUBLIC
*  FINAL
*  CREATE PUBLIC .
*
*  PUBLIC SECTION.
*  PROTECTED SECTION.
*  PRIVATE SECTION.
*ENDCLASS.
*
*
*
*CLASS zbp_dw_servicio_detalle_19 IMPLEMENTATION.
*ENDCLASS.
*CLASS zbp_dw_servicio_detalle_19 DEFINITION
*  PUBLIC
*  ABSTRACT
*  FINAL
*  FOR BEHAVIOR OF zi_dw_servicio_detalle_19.
*ENDCLASS.
*
*CLASS zbp_dw_servicio_detalle_19 IMPLEMENTATION.
*ENDCLASS.
*CLASS zbp_dw_servicio_detalle_19 DEFINITION
*  PUBLIC
*  ABSTRACT
*  FINAL
*  FOR BEHAVIOR OF zi_dw_servicio_detalle_19.
*ENDCLASS.
*
*CLASS zbp_dw_servicio_detalle_19 IMPLEMENTATION.
*ENDCLASS.
*CLASS zbp_dw_servicio_detalle_19 DEFINITION
*  PUBLIC
*  FINAL
*  FOR BEHAVIOR OF zi_dw_servicio_detalle_19.
*
*  PUBLIC SECTION.
*    METHODS get_instance_authorizations
*      FOR INSTANCE AUTHORIZATION
*      IMPORTING keys REQUEST requested_authorizations
*      FOR Servicio RESULT result.
*
*ENDCLASS.
*
*CLASS zbp_dw_servicio_detalle_19 IMPLEMENTATION.
*
*  METHOD get_instance_authorizations.
*    LOOP AT keys INTO DATA(key).
*      APPEND VALUE #(
*        %tky    = key-%tky
*        %update = if_abap_behv=>auth-allowed
*        %delete = if_abap_behv=>auth-allowed
*      ) TO result.
*    ENDLOOP.
*  ENDMETHOD.
*
*ENDCLASS.
CLASS zbp_dw_servicio_detalle_19 DEFINITION
  PUBLIC
  ABSTRACT
  FINAL
  FOR BEHAVIOR OF zi_dw_servicio_detalle_19.
ENDCLASS.



CLASS ZBP_DW_SERVICIO_DETALLE_19 IMPLEMENTATION.
ENDCLASS.
