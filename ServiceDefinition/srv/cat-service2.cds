using {com.acc.odataproj as my } from '../db/schema2';

service BusinessPartnerService @(path: '/exercise2') {
// example for exclude properties
    entity Suppliers as projection on my.BusinessPartnerEntity excluding {
        createdAt,
        createdBy,
        deliveryCustomerName,
        deliveryCustomerAddress
    };

    entity Customers as projection on my.BusinessPartnerEntity {
        id as companyId, 
        deliveryCustomerName as companyName,
        deliveryCustomerAddress as companyHeadquarters
    };
}