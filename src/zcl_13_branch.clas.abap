CLASS zcl_13_branch DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_13_BRANCH IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* Declarations
**************************

    DATA number1 TYPE i.
    DATA number2 TYPE i.
    DATA op TYPE c LENGTH 1.
    DATA result TYPE p LENGTH 8 DECIMALS 2.
    DATA output TYPE string.


* Input Values
**************************

    number1 = -8.
    number2 = 3.
    op = '+'.

* Calculation
**************************

*    DATA(result) = number1 / number2.
IF op = '+' OR op = '-' OR op = '*' OR op = '/'.
  CASE op.
    WHEN '+'.
result = number1 + number2.
    WHEN '-'.
       result = number1 - number2.
    WHEN '*'.
       result = number1 * number2.
   WHEN '/'.
*   IF number2 <> 0.
*     result = number1 / number2.
*   ELSE.
*   out->write('Fehler: Division durch Null ist nicht erlaubt.').
*    ENDIF.

 TRY.
          result = number1 / number2.
        CATCH cx_sy_zerodivide.
          output = |Division by zero is not defined|.
      ENDTRY.
  WHEN OTHERS.
     output = |Ungültiger Operator'|.
  ENDCASE.
ENDIF.

 IF output IS INITIAL.  "no error so far
    output = |{ number1 } { op } { number2 } = { result }|.
  ENDIF.


* Output
**************************

    out->write( output ).

  ENDMETHOD.
ENDCLASS.
