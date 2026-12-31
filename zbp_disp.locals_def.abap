CLASS lcl_disp DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS setInitial FOR DETERMINE ON MODIFY
      IMPORTING keys FOR Disp~setInitial.
    METHODS validateData FOR VALIDATE ON SAVE
      IMPORTING keys FOR Disp~validateData.
    METHODS refresh FOR MODIFY
      IMPORTING keys FOR ACTION Disp~refresh RESULT result.
ENDCLASS.
