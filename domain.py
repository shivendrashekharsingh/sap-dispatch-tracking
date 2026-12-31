def evaluate(carrier_status):
    return {"PICKED_UP": "picked_up", "IN_TRANSIT": "in_transit", "DELIVERED": "delivered"}.get(carrier_status, "review")
