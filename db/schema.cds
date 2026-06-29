namespace RiskManagement;

using { API_BUSINESS_PARTNER } from '../srv/external/API_BUSINESS_PARTNER';

entity Risks
{
    key id : UUID;
    title : String(100);
    prio : String(5);
    descr : String(100);
    impact : Integer;
    criticality : Integer;
    mitigation : Association to one Mitigations;
    supplier : Association to one API_BUSINESS_PARTNER.A_BusinessPartner;
}

entity Mitigations
{
    key ID : UUID;
    createdAt : String(100);
    createdBy : String(100);
    description : String(100);
    owner : String(100);
    timeline : String(100);
    risks : Association to many Risks on risks.mitigation = $self;
}
