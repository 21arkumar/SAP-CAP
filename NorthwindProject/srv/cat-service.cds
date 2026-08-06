using Northwind as external from './external/Northwind.csn';

service MyService{
    entity products as projection on external.Products{
        key ProductID,
        ProductName
    };
}