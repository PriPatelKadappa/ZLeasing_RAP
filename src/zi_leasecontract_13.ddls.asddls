@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Lease Contract CDS'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_LeaseContract_13 as select from zlease_con_13
association to parent ZI_Aircraft_13 as _Aircraft 
on $projection.AircraftId = _Aircraft.AircraftId
{
    key contract_no as ContractNo,
    aircraft_id as AircraftId,
    operator_name as OperatorName,
    contract_type as ContractType,
    start_date as StartDate,
    end_date as EndDate,
    @Semantics.amount.currencyCode: 'Currency'
    monthly_rent as MonthlyRent,
    currency as Currency,
    status as Status,
    _Aircraft
}
