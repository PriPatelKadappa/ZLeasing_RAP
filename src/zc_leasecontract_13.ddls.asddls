@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Contract Projection'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZC_LeaseContract_13 as projection on ZI_LEASECONTRACT_13
{
    key ContractNo,
    AircraftId,
    OperatorName,
    ContractType,
    StartDate,
    EndDate,
    @Semantics.amount.currencyCode: 'Currency'
    MonthlyRent,
    Currency,
    Status,
    /* Associations */
    _Aircraft : redirected to parent ZC_Aircraft_13 
}
