CLASS lhc_Order DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR Order RESULT result.

    METHODS setOrderDate FOR DETERMINE ON MODIFY
      IMPORTING keys FOR Order~setOrderDate.

    METHODS validateCurrency FOR VALIDATE ON SAVE
      IMPORTING keys FOR Order~validateCurrency.

    METHODS validateCustomer FOR VALIDATE ON SAVE
      IMPORTING keys FOR Order~validateCustomer.

ENDCLASS.

CLASS lhc_Order IMPLEMENTATION.

  METHOD get_instance_authorizations.
    result = VALUE #( FOR key IN keys
                        ( %tky        = key-%tky
                          %update      = if_abap_behv=>auth-allowed
                          %delete      = if_abap_behv=>auth-allowed
                          %assoc-_Item = if_abap_behv=>auth-allowed ) ).
  ENDMETHOD.

  METHOD setOrderDate.
    DATA(today) = cl_abap_context_info=>get_system_date( ).

    MODIFY ENTITIES OF zr_bm5d51_order IN LOCAL MODE
      ENTITY Order
        UPDATE FIELDS ( OrderDate )
        WITH VALUE #( FOR key IN keys ( %tky      = key-%tky
                                        OrderDate = today ) )
      FAILED DATA(modify_failed)
      REPORTED DATA(modify_reported).
  ENDMETHOD.

  METHOD validateCurrency.
    DATA currency_exists TYPE abap_boolean.

    READ ENTITIES OF zr_bm5d51_order IN LOCAL MODE
      ENTITY Order
        FIELDS ( CurrencyCode )
        WITH CORRESPONDING #( keys )
      RESULT DATA(orders).

    LOOP AT orders INTO DATA(order).
      CLEAR currency_exists.

      IF order-CurrencyCode IS NOT INITIAL.
        SELECT SINGLE @abap_true
          FROM I_Currency
          WHERE Currency = @order-CurrencyCode
          INTO @currency_exists.
      ENDIF.

      IF currency_exists = abap_false.
        APPEND VALUE #( %tky = order-%tky ) TO failed-order.

        APPEND VALUE #( %tky                  = order-%tky
                        %state_area           = 'VALIDATE_CURRENCY'
                        %element-CurrencyCode = if_abap_behv=>mk-on
                        %msg                  = new_message_with_text(
                                                  severity = if_abap_behv_message=>severity-error
                                                  text     = 'Currency code is not valid' ) )
               TO reported-order.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD validateCustomer.
    DATA customer_exists TYPE abap_boolean.

    READ ENTITIES OF zr_bm5d51_order IN LOCAL MODE
      ENTITY Order
        FIELDS ( Customer )
        WITH CORRESPONDING #( keys )
      RESULT DATA(orders).

    LOOP AT orders INTO DATA(order).
      CLEAR customer_exists.

      IF order-Customer IS NOT INITIAL.
        SELECT SINGLE @abap_true
          FROM I_BusinessPartner
          WHERE BusinessPartner = @order-Customer
          INTO @customer_exists.
      ENDIF.

      IF customer_exists = abap_false.
        APPEND VALUE #( %tky = order-%tky ) TO failed-order.

        APPEND VALUE #( %tky              = order-%tky
                        %state_area       = 'VALIDATE_CUSTOMER'
                        %element-Customer = if_abap_behv=>mk-on
                        %msg              = new_message_with_text(
                                              severity = if_abap_behv_message=>severity-error
                                              text     = 'Customer does not exist' ) )
               TO reported-order.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

ENDCLASS.


CLASS lhc_Item DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS calcTotal FOR DETERMINE ON MODIFY
      IMPORTING keys FOR Item~calcTotal.

ENDCLASS.

CLASS lhc_Item IMPLEMENTATION.

  METHOD calcTotal.
    DATA total   TYPE zbm5d51_ord-total_amount.
    DATA updates TYPE TABLE FOR UPDATE zr_bm5d51_order.

    READ ENTITIES OF zr_bm5d51_order IN LOCAL MODE
      ENTITY Item BY \_Order
        FIELDS ( OrderUuid )
        WITH CORRESPONDING #( keys )
      RESULT DATA(orders).

    SORT orders BY OrderUuid.
    DELETE ADJACENT DUPLICATES FROM orders COMPARING OrderUuid.

    READ ENTITIES OF zr_bm5d51_order IN LOCAL MODE
      ENTITY Order BY \_Item
        FIELDS ( OrderUuid Quantity NetPrice )
        WITH CORRESPONDING #( orders )
      RESULT DATA(items).

    LOOP AT orders INTO DATA(order).
      CLEAR total.

      LOOP AT items INTO DATA(item) WHERE OrderUuid = order-OrderUuid.
        total = total + item-Quantity * item-NetPrice.
      ENDLOOP.

      APPEND VALUE #( %tky        = order-%tky
                      TotalAmount = total ) TO updates.
    ENDLOOP.

    MODIFY ENTITIES OF zr_bm5d51_order IN LOCAL MODE
      ENTITY Order
        UPDATE FIELDS ( TotalAmount )
        WITH updates
      FAILED DATA(modify_failed)
      REPORTED DATA(modify_reported).
  ENDMETHOD.

ENDCLASS.
