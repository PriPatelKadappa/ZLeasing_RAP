CLASS lhc_Aircraft DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      keys REQUEST requested_authorizations FOR Aircraft RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      REQUEST requested_authorizations FOR Aircraft RESULT result.

ENDCLASS.

CLASS lhc_Aircraft IMPLEMENTATION.

  METHOD get_instance_authorizations.
   result = VALUE #( FOR key IN keys
    ( %tky             = key-%tky
      %update          = if_abap_behv=>auth-allowed
      %delete          = if_abap_behv=>auth-allowed
       ) ).

  ENDMETHOD.

  METHOD get_global_authorizations.

    IF requested_authorizations-%create = if_abap_behv=>mk-on.
    result-%create = if_abap_behv=>auth-allowed.
  ENDIF.

  ENDMETHOD.

ENDCLASS.
