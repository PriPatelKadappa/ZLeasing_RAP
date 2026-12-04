@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Aircraft CDS'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_Aircraft_13 as 

select from zaircraft_13
composition[0..*] of  ZI_LeaseContract_13 as _Contract
{
    key aircraft_id as AircraftId,
    msn as Msn,
    registration as Registration,
    aircraft_type as AircraftType,
    engine_type as EngineType,
    cycles_to_service as CyclesToService,
    @Semantics.quantity.unitOfMeasure: 'WeightUnit'
    max_takeoff_weight as MaxTakeoffWeight,
    weight_unit as WeightUnit,
    _Contract
  
}
