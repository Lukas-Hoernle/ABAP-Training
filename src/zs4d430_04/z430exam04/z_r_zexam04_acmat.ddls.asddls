@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Occupancy per warehouse'
define view entity Z_R_ZEXAM04_ACMAT
  as select from zexam04_acmat
{
  key factory_warehouse as FactoryWarehouse,
      @Semantics.quantity.unitOfMeasure: 'UnitMeas'
      sum( quant_warehouse ) as TotalQuantity,
      unit_meas as UnitMeas
}
where unit_meas = 'M3'
group by factory_warehouse, unit_meas
