@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PO Header Interface'
//@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
@VDM.viewType: #BASIC
define root view entity ZASR_I_EKKO as select from zasr_ekko
composition [0..*] of ZASR_I_EKPO as _Iteminfo
{
key purno as purno,
    comcode as comcode,
     potype as  potype,
     vendor as vendor,
     org as org,
     pogroup as pogroup,
     @Semantics.systemDateTime.localInstanceLastChangedAt: true
    totlackchanged as totlackchanged,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
     lchangedat as lchangedat,
    
    _Iteminfo // Make association public
}
