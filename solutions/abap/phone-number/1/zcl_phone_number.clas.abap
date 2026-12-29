CLASS zcl_phone_number DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    METHODS clean
      IMPORTING
        !number       TYPE string
      RETURNING
        VALUE(result) TYPE string
      RAISING
        cx_parameter_invalid.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.


CLASS zcl_phone_number IMPLEMENTATION.

  METHOD clean.
     DATA(lv_number) = replace( val = number
                                 pcre = '[^0-9]'
                                 with = '' 
                                 occ = 0
                               ).
    IF strlen( lv_number ) = 11 AND lv_number(1) = '1'.
      lv_number = lv_number+1. "Skip the first char and start from the 2th
    ENDIF.

    IF NOT matches( val = lv_number pcre = '^[2-9][0-9]{2}[2-9][0-9]{6}$' ).
      RAISE EXCEPTION TYPE cx_parameter_invalid.
    ENDIF.

    result = lv_number.
  ENDMETHOD.
ENDCLASS.
