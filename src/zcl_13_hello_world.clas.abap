CLASS zcl_13_hello_world DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_13_HELLO_WORLD IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  DATA lv_demo_01 TYPE string VALUE '123' .
    out->write( 'Hello word' ).
    CONCATENATE ` 12` lv_demo_01 INTO lv_demo_01.
     out->write( lv_demo_01 ).
  ENDMETHOD.
ENDCLASS.
