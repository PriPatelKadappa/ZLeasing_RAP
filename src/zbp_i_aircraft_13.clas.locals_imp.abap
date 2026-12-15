CLASS lhc_leasecontract DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS validateDates FOR VALIDATE ON SAVE
      keys FOR LeaseContract~validateDates.

ENDCLASS.

CLASS lhc_leasecontract IMPLEMENTATION.

  METHOD validateDates.

  READ ENTITIES OF ZI_Aircraft_13 IN LOCAL MODE
  ENTITY LeaseContract
  FIELDS ( StartDate EndDate )
  WITH CORRESPONDING #( KEYS )
  RESULT DATA(contracts).

  LOOP AT contracts into data(contract).

  if contract-StartDate IS INITIAL or contract-EndDate IS INITIAL.
* skip adding record
CONTINUE.
  endif.
  if contract-EndDate <= contract-StartDate.
  APPEND VALUE #( %tky = contract-%tky ) TO failed-leasecontract.
  APPEND VALUE #( %tky = contract-%tky %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error text = 'End Date must be after the Start Date' ) %element-EndDate = if_abap_behv=>mk-on ) TO reported-leasecontract.
  endif.

  endloop.

  ENDMETHOD.

ENDCLASS.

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
