@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Aircraft Projection'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_Aircraft_13
 provider contract transactional_query
  as projection on ZI_Aircraft_13
{
    key AircraftId,
    Msn,
    Registration,
    AircraftType,
    EngineType,
    CyclesToService,
    @Semantics.quantity.unitOfMeasure: 'WeightUnit'
    MaxTakeoffWeight,
    WeightUnit,
    LocalLastChangedAt,
    LastChangedAt,
    
   
    /* Associations */
    _Contract:redirected to composition child ZC_LeaseContract_13
}
