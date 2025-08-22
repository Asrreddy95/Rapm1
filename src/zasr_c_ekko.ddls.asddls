@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PO Header Consum'
//@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZASR_C_EKKO provider contract transactional_query as projection on ZASR_I_EKKO 
{
    key purno,
    comcode,
    potype,
    vendor,
    org,
    pogroup,
    lchangedat,
    _Iteminfo: redirected to composition child ZASR_C_EKPO
}
