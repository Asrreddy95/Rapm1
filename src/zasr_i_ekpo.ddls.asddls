@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PO Item Interface'
//@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
@VDM.viewType: #BASIC

define view entity ZASR_I_EKPO as select from zasr_ekpo
association to parent ZASR_I_EKKO as _Header on $projection.purno = _Header.purno
{
   key purno as purno,
   key purit as puritem,
   mat as material,
  @Semantics.quantity.unitOfMeasure: 'uom'
   qty as qty,
   uom as uom,
   plant as  plant,
   icat as icat,
   delflag as delflag,
    _Header
   
}
