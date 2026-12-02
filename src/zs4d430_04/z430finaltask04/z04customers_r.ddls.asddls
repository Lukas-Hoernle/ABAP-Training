@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Kunden (Basisansicht)'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z04CUSTOMERS_R as select from z04customers
{
    key customerid as Customerid,
    first_name as FirstName,
    last_name as LastName,
    city as City,
    street as Street,
    postcode as Postcode
}
