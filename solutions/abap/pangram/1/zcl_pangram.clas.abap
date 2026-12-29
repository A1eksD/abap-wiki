CLASS zcl_pangram DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    METHODS is_pangram
      IMPORTING
        VALUE(sentence) TYPE string
      RETURNING
        VALUE(result) TYPE abap_bool.
  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.


CLASS zcl_pangram IMPLEMENTATION.
  METHOD is_pangram.
    DATA(lv_strings) = to_lower( sentence ).
    DATA(lv_alphabet) = to_lower( sy-abcde ).
    REPLACE ALL OCCURRENCES OF ` ` IN lv_strings WITH ``.

    DO strlen( lv_alphabet ) TIMES.
      DATA(lv_index) = sy-index - 1.
      DATA(lv_char) = lv_alphabet+lv_index(1).

      find lv_char in lv_strings.
      if sy-subrc <> 0 .
        result = abap_false.
        RETURN.
      ENDIF.
    ENDDO.
    result = abap_true.
  ENDMETHOD.


ENDCLASS.
