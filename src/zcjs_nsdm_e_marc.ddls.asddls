@AbapCatalog.preserveKey: true
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.sqlViewName: 'ZJS_V_NSDM_MARC'
@EndUserText.label: 'MARC Compatibility View'

@ObjectModel.usageType.sizeCategory: #L
@ObjectModel.usageType.serviceQuality: #C
@ObjectModel.usageType.dataClass: #TRANSACTIONAL
@ClientHandling.algorithm: #AUTOMATED
@AccessControl.authorizationCheck: #NOT_ALLOWED
//@AbapCatalog.viewEnhancementCategory: #PROJECTION_LIST
define view zcjs_nsdm_e_marc
  as select from zdjs_marc
{
  key matnr as Matnr,
  key werks as Werks,
      mmsta as Mmsta,
      beskz as Beskz
}
