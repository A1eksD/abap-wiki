CLASS zcl_itab_aggregation DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES group TYPE c LENGTH 1.
    TYPES: BEGIN OF initial_numbers_type,
             group  TYPE group,
             number TYPE i,
           END OF initial_numbers_type,
           initial_numbers TYPE STANDARD TABLE OF initial_numbers_type WITH EMPTY KEY.

    TYPES: BEGIN OF aggregated_data_type,
             group   TYPE group,
             count   TYPE i,
             sum     TYPE i,
             min     TYPE i,
             max     TYPE i,
             average TYPE f,
           END OF aggregated_data_type,
           aggregated_data TYPE STANDARD TABLE OF aggregated_data_type WITH EMPTY KEY.

    METHODS perform_aggregation
      IMPORTING
        initial_numbers        TYPE initial_numbers
      RETURNING
        VALUE(aggregated_data) TYPE aggregated_data.
  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.



CLASS zcl_itab_aggregation IMPLEMENTATION.
  METHOD perform_aggregation.
    DATA(temp_data) = initial_numbers.
    
    LOOP AT temp_data INTO DATA(row).

      Read TABLE aggregated_data ASSIGNING FIELD-SYMBOL(<agg>) WITH KEY group = row-group.
      IF sy-subrc <> 0.
        APPEND VALUE #( group = row-group 
                        min = row-number
                        max = row-number
                      ) TO aggregated_data ASSIGNING <agg>.
      ENDIF.  
      
      <agg>-count = <agg>-count + 1.
      <agg>-sum = <agg>-sum + row-number.
      
      IF row-number > <agg>-max .
        <agg>-max = row-number.
      ENDIF.
      IF row-number < <agg>-min.
        <agg>-min = row-number.
      ENDIF.
    ENDLOOP.

    LOOP AT aggregated_data ASSIGNING <agg>.
      <agg>-average = <agg>-sum / <agg>-count.
    ENDLOOP.
    
  ENDMETHOD.

ENDCLASS.
