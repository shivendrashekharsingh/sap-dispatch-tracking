CLASS lcl_disp IMPLEMENTATION.
  METHOD setInitial.
    MODIFY ENTITIES OF ZI_DispatchTrack IN LOCAL MODE
      ENTITY Disp UPDATE FIELDS ( Status )
      WITH VALUE #( FOR key IN keys ( %tky = key-%tky Status = 'N' ) ).
  ENDMETHOD.
  METHOD validateData.
    READ ENTITIES OF ZI_DispatchTrack IN LOCAL MODE
      ENTITY Disp ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(rows).
    LOOP AT rows INTO DATA(row).
      IF row-TrackingRef IS INITIAL.
        APPEND VALUE #( %tky = row-%tky ) TO failed-Disp.
        APPEND VALUE #( %tky = row-%tky
          %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                        text = 'Tracking reference is required' ) ) TO reported-Disp.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.
  METHOD refresh.
    READ ENTITIES OF ZI_DispatchTrack IN LOCAL MODE
      ENTITY Disp ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(rows).
    LOOP AT rows INTO DATA(row).
      DATA lv_status TYPE c LENGTH 1.
      CASE row-CarrierStatus.
        WHEN 'PICKED_UP'. lv_status = 'P'.
        WHEN 'IN_TRANSIT'. lv_status = 'T'.
        WHEN 'DELIVERED'. lv_status = 'D'.
        WHEN OTHERS. lv_status = 'R'.
      ENDCASE.
      MODIFY ENTITIES OF ZI_DispatchTrack IN LOCAL MODE
        ENTITY Disp UPDATE FIELDS ( Status )
        WITH VALUE #( ( %tky = row-%tky Status = lv_status ) ).
    ENDLOOP.
    READ ENTITIES OF ZI_DispatchTrack IN LOCAL MODE
      ENTITY Disp ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(updated).
    result = VALUE #( FOR item IN updated ( %tky = item-%tky %param = item ) ).
  ENDMETHOD.
ENDCLASS.
