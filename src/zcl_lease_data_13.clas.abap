CLASS zcl_lease_data_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PRIVATE SECTION.
    DATA mv_flag_clear_table type abap_boolean.
    DATA mv_aircraft_counter type i.
    DATA mv_contract_counter type i.



ENDCLASS.

CLASS zcl_lease_data_13 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  DELETE from zlease_con_13.
  DELETE from zaircraft_13.

  INSERT zaircraft_13 FROM table @( value #(
  ( aircraft_id = 'AC001' msn = '5120' registration = 'D-AXYZ'
      aircraft_type = 'A320' engine_type = 'CFM56-5B'
      cycles_to_service = 4000
      max_takeoff_weight = '78000' weight_unit = 'KG' )

      ( aircraft_id = 'CC001' msn = '8120' registration = 'B-ATYZ'
      aircraft_type = 'A120' engine_type = 'BFM56-5B'
      cycles_to_service = 8000
      max_takeoff_weight = '68000' weight_unit = 'KG' )



      ( aircraft_id = 'BC001' msn = '6220' registration = 'F-ATYZ'
      aircraft_type = 'F120' engine_type = 'GXM56-5B'
      cycles_to_service = 5000
      max_takeoff_weight = '75000' weight_unit = 'KG' )

       ( aircraft_id = 'FC001' msn = '3220' registration = 'FX-ATYZ'
      aircraft_type = 'M240' engine_type = 'GXM46-3A'
      cycles_to_service = 5000
      max_takeoff_weight = '55000' weight_unit = 'KG' )

       ) ).

  INSERT zlease_con_13 FROM TABLE @( VALUE #( ( contract_no = 'LAC001-1' aircraft_id = 'AC001'
      operator_name = 'Example Air' contract_type = 'O'
      start_date = '20250101' end_date = '20291231'
      monthly_rent = '350000' currency = 'EUR' status = 'A' )

      ( contract_no = 'LCC001-1' aircraft_id = 'CC001'
      operator_name = 'Example Air B' contract_type = 'O'
      start_date = '20250105' end_date = '20301231'
      monthly_rent = '250000' currency = 'EUR' status = 'A' )

         ( contract_no = 'LCC001-2' aircraft_id = 'CC001'
      operator_name = 'Example Air C' contract_type = 'O'
      start_date = '20230105' end_date = '20241231'
      monthly_rent = '250000' currency = 'EUR' status = 'T' )

      ( contract_no = 'LBC001-1' aircraft_id = 'BC001'
      operator_name = 'Air France' contract_type = 'F'
      start_date = '20250101' end_date = '20311231'
      monthly_rent = '450000' currency = 'USD' status = 'A' )

       ) ).

   if sy-subrc = 0.
   out->write( 'DATA loaded successfully' ).
   endif.


  ENDMETHOD.
ENDCLASS.
