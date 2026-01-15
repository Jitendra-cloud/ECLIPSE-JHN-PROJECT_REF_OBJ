@VDM.private: true
@AbapCatalog.sqlViewName: 'ZJS_PSR_AD_EMAIL'
@AbapCatalog.compiler.compareFilter: true
@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'F4 Search Help for Email Addresses'
@VDM.viewType: #BASIC
define view ZCJS_P_USER_ADDR_EMAIL
  as select distinct from  zdjs_usr02
    inner join             zdjs_usr21 on zdjs_usr02.bname = zdjs_usr21.bname
    left outer to one join zdjs_adr6  on  zdjs_usr21.persnumber = zdjs_adr6.persnumber
                                      and zdjs_usr21.addrnumber = zdjs_adr6.addrnumber
                                      and zdjs_adr6.date_from   = '00010101'
{
  key zdjs_usr21.mandt,
  key zdjs_usr21.bname,
      zdjs_adr6.smtp_addr,
      zdjs_adr6.flgdefault,
      @Consumption.hidden: true
      zdjs_usr02.class // Do not export usergroup!
}
