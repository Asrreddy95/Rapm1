CLASS zasr_ekko_eml DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
*  METHODS eml_create.
  INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZASR_EKKO_EML IMPLEMENTATION.


METHOD if_oo_adt_classrun~main.


*Creation
*MODIFY entity zasr_i_ekko
*create
*SET FIELDS WITH VALUE #( ( %cid = 'PO1'
*
*     comcode = '2910'
*     potype = 'NCB'
*     vendor = 'ZZPW1710'
*     org  = 1510
*     pogroup = 2910 ) )
*
*     FAILED DATA(lt_create_failed)
*     REPORTED data(lt_create_reported).
*
*     commit entities
*     RESPONSE OF zasr_i_ekko
*     FAILED data(lt_commit_fieled)
*     REPORTED DATA(lt_commit_reported1).
*
*     out->write( 'Case 1 : New Po header rec created ' ).
*
*MODIFY entity zasr_i_ekko
*create
*FIELDS ( comcode potype vendor org pogroup )
*
*WITH VALUE #( ( %cid = 'PO2'
*     comcode = '1210'
*     potype = 'NCB'
*     vendor = 'ZZPW1710'
*     org  = 1510
*     pogroup = 2910 ) )
*
*     CREATE BY \_Iteminfo FIELDS ( material qty plant  icat delflag )
*     WITH VALUE #( ( %cid_ref = 'PO2'
*     %target = VALUE #( ( %cid = 'Poitem'
*                      material = 'tn450'
*                      qty = '2'
*                      plant = '1712'
*                      icat = 'cb1'
*                      delflag = 'X' ) ) ) )
*
*    FAILED FINAL(lt_create_failed2)
*    REPORTED FINAL(lt_create_reported2)
*    MAPPED FINAL(lt_create_mapped2).
*
*    COMMIT ENTITIES
*    RESPONSE OF zasr_i_ekko
*    FAILED DATA(lt_commit_failed2)
*    REPORTED DATA(lt_commit_reported2).
*
*        out->write( 'Case 2: New Po and Item records created' ).
*
**UPDATE
*
* DATA : lt_update TYPE TABLE FOR UPDATE zasr_i_ekko.
* lt_update = value #( ( purno = '9EDEC584852D1FD09FA3A8B7605154AF' org = 1234 ) ).
*
* MODIFY entities of zasr_i_ekko
* ENTITY _Header
* UPDATE
* FIELDS ( org )
* with lt_update
* FAILED DATA(lt_Failed_update)
* REPORTED DATA(lt_commit_upd).
*
*  COMMIT ENTITIES.
*
*    out->write( 'Entity Updated Successfully' ).

* DELETE

* MODIFY ENTITIES OF zasr_i_ekko
* ENTITY _Header
* DELETE
* FROM VALUE #( ( purno = '6AB9A638E48F1FD09BF24F490D62DBC1' ) )
* FAILED DATA(lt_Failed_del)
* REPORTED DATA(lt_commit_del).
*
*  COMMIT ENTITIES
*  RESPONSE OF zasr_i_ekko
*  FAILED DATA(lt_commit_fail3)
*  REPORTED DATA(lt_commit_report3).
*
* IF lt_failed_del IS NOT INITIAL OR lt_commit_fail3 IS NOT INITIAL.
*    out->write( |Deletion failed!| ).
*  ELSE.
*    out->write( |Entity deleted successfully.| ).
*  ENDIF.

  READ ENTITIES OF zasr_i_ekko
  ENTITY _Header
  FROM VALUE #( ( purno = '6EFF300005091FE09BF8694FA8C76058' ) )
  RESULT data(lt_read).


  READ ENTITIES OF zasr_i_ekko
  ENTITY _Header
  FIELDS ( comcode org )
  with VALUE #( ( purno = '6EFF300005091FE09BF8694FA8C76058' ) )
  RESULT data(lt_read_few).

ENDMETHOD.
ENDCLASS.
