CLASS zcl_13_iterate DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_13_ITERATE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    CONSTANTS  max_count TYPE i VALUE 20.
    DATA numbers TYPE TABLE OF i.
    DATA output TYPE TABLE OF string.
    DATA counter TYPE i VALUE 0.
    DO max_count TIMES.
      CASE sy-index.
        WHEN 1.
          APPEND 0 TO numbers.
        WHEN 2.
          APPEND 1 TO numbers.
        WHEN OTHERS.
          APPEND numbers[ sy-index - 2 ]
               + numbers[ sy-index - 1 ]
              TO numbers.
      ENDCASE.
    ENDDO.
    LOOP AT numbers INTO DATA(number).
      counter = counter + 1.
      APPEND | { counter }: { number } | TO output.

    ENDLOOP.
    out->write(
    data = output
    name = |die erste { max_count } Fibonaccis| ).

  ENDMETHOD.
ENDCLASS.
