@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Agency View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity Z0019_AGENCY
  as select from /dmo/agency
{
  key agency_id       as AgencyID,
      name            as Name,
      street          as Street,
      postal_code     as PostalCode,
      city            as City,
      country_code    as CountryCode,
      phone_number    as PhoneNumber,
      email_address   as EmailAddress,
      web_address     as WebAddress,  
      last_changed_at as LastChangedAt
}
