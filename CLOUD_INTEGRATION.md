# Dispatch status integration

## Proposed iFlow

1. Receive a shipment reference from the application.
2. Call the carrier service and map its response into the dispatch status contract.
3. Update CarrierStatus on the RAP entity and invoke refresh.
4. Route unknown carrier statuses to review. Record failed exchanges for later review.

## Example carrier response

```json
{"trackingRef":"TRACK-1001","carrierStatus":"IN_TRANSIT"}
```

The RAP action maps PICKED_UP, IN_TRANSIT and DELIVERED to P, T and D. Other values map to R. The `zcl_dispatch_reader.clas.abap` example reads a JSON response from a public test endpoint. It is not connected to a carrier or an iFlow. Validate the endpoint and response contract in your test environment.
