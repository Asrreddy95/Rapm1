@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PO Item Consum'
//@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZASR_C_EKPO as projection on ZASR_I_EKPO
{
    key purno,
    key puritem,
    material,
    @Semantics.quantity.unitOfMeasure: 'uom'
    qty,
    uom,
    plant,
    icat,
    delflag,
    _Header: redirected to parent ZASR_C_EKKO
}
