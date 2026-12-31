CLASS zcl_dispatch_reader DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS read_status
      IMPORTING iv_url TYPE string
      RETURNING VALUE(rv_body) TYPE string
      RAISING cx_http_dest_provider_error cx_web_http_client_error.
ENDCLASS.

CLASS zcl_dispatch_reader IMPLEMENTATION.
  METHOD read_status.
    DATA(destination) = cl_http_destination_provider=>create_by_url( iv_url ).
    DATA(client) = cl_web_http_client_manager=>create_by_http_destination( destination ).
    DATA(response) = client->execute( if_web_http_client=>get ).
    rv_body = response->get_text( ).
  ENDMETHOD.
ENDCLASS.
