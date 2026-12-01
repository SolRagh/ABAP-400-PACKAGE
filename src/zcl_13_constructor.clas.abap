CLASS zcl_13_constructor DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.



CLASS ZCL_13_CONSTRUCTOR IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA connection TYPE REF TO lcl_connection.
    DATA connections TYPE TABLE OF REF TO lcl_connection.

* First Instance
**********************************************************************
    connection = NEW lcl_connection(
      i_carrier_id    = 'AA'
      i_connection_id = '004' ).






    TRY.
        connection = NEW lcl_connection(
             i_carrier_id    = 'LH'
             i_connection_id = '0400'
         ).

*        connection->carrier_id    = 'LH'.
*        connection->connection_id = '0400'.

        APPEND connection TO connections.

      CATCH cx_abap_invalid_value.
        out->write( `Method call failed` ).
    ENDTRY.

* Second instance
**********************************************************************

    connection = NEW lcl_connection(
            i_carrier_id    = 'AA'
            i_connection_id = '0400'
        )..

    TRY.
        connection = NEW lcl_connection(
             i_carrier_id    = 'AA'
             i_connection_id = '0017'
         ).

*        connection->carrier_id    = 'AA'.
*        connection->connection_id = '0017'.

        APPEND connection TO connections.

      CATCH cx_abap_invalid_value.
        out->write( `Method call failed` ).
    ENDTRY.

* Third instance
**********************************************************************
    Connection = NEW lcl_connection(
            i_carrier_id    = 'FF'
            i_connection_id = '0410'
        ).

    TRY.
        connection = NEW lcl_connection(
             i_carrier_id    = 'FF'
             i_connection_id = '0410'
         ).

*        connection->carrier_id    = 'AA'.
*        connection->connection_id = '0017'.

        APPEND connection TO connections.

      CATCH cx_abap_invalid_value.
        out->write( `Method call failed` ).
    ENDTRY.



* Output
**********************************************************************

    LOOP AT connections INTO connection.

      out->write( connection->get_output( ) ).

    ENDLOOP.

  ENDMETHOD.
ENDCLASS.
