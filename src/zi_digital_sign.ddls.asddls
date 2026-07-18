@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface for digital signature'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_DIGITAL_SIGN
  as select distinct from    I_BillingDocument     as a
    left outer join zdb_digital_sign      as b on a.BillingDocument = b.billingdocument
    left outer join ZI_BILLINGINV         as c on a.BillingDocument = c.BillingDocument
    left outer join I_BillingDocumentItem as d on a.BillingDocument = d.BillingDocument
    left outer join I_Customer            as e on e.Customer = d.SoldToParty
    left outer join zei_api_url           as f on f.bukrs = a.CompanyCode
                                               and ( f.param1 = '27AAFCM1550P1Z5' or f.param1 = '27AACCM1261A1Z3' )     
{
  key a.BillingDocument,
  key a.CompanyCode,
  key a.FiscalYear,
//      a.base64_3,
      b.currdate,
      b.m_ind,
      b.lv_send_mail,
      c.Irn,

      @Semantics.amount.currencyCode: 'TransactionCurrency'
      d.NetAmount,
      d.TransactionCurrency,
      e.Customer,
      e.CustomerName,
      b.zsigninv1,
      b.cust_mail,
      b.cust_mailcc,
      b.send_mail,
      b.sign_page,
      b.sign_cord,
      f.param1 as gst,
      f.param2 as username,
      f.param3 as token,
      case a.CompanyCode
        when '1000' then concat( concat('DS MPM PRIVATE LIMITED 01 (', $session.user), ')' )
        when '2000' then concat( concat('DS MPM Durrans Refracoat Private Limited (', $session.user), ')' )
        else concat( concat('(', $session.user), ')' ) 
      end as sign_title,
//      $session.user as sign_title,
//      b.sign_title,
      b.sign_email,
      b.sign_location

}
where
  c.Irn <> ''
