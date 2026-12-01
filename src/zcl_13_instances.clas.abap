CLASS zcl_13_instances DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_13_INSTANCES IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA connection TYPE REF TO lcl_connection.
  DATA connections TYPE TABLE of REF TO lcl_connection.
  connection = NEW #( ).
connection->carrier_id    = 'LH'.
connection->connection_id = '0400'.
APPEND connection to connections.


connection = NEW #( ).
connection->carrier_id    = 'AA'.
connection->connection_id = '0100'.
APPEND connection to connections.


connection = NEW #( ).
connection->carrier_id    = 'FR'.
connection->connection_id = '0420'.
APPEND connection to connections.


  ENDMETHOD.
ENDCLASS.
