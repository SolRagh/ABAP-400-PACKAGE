CLASS zcl_13_eml DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_13_EML IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    DATA agencies_upd TYPE TABLE FOR UPDATE /dmo/i_agencytp.
    agencies_upd = VALUE #( ( agencyid = '070013' name = 'My agency RAGH' ) ).
    MODIFY ENTITIES OF /dmo/i_agencytp
    ENTITY /dmo/agency
    UPDATE FIELDS ( name )
    WITH agencies_upd.

    COMMIT ENTITIES.

    out->write( `update done` ).
  ENDMETHOD.
ENDCLASS.
