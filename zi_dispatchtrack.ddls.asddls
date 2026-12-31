@EndUserText.label: 'Dispatch Tracking'
define root view entity ZI_DispatchTrack
  as select from zdisp_hdr
{
  key id as ShipmentId,
      tracking_ref as TrackingRef,
      carrier_status as CarrierStatus,
      status as Status,
      @Semantics.systemDateTime.lastChangedAt: true
      changed_at as ChangedAt
}
