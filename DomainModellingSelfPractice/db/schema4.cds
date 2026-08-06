namespace my.AssetManagement;
using {cuid, managed} from '@sap/cds/common';

entity AssetCategories: cuid{
    categoryName: String;
    parentCategory: Association to AssetCategories;
    subCategories: Association to many AssetCategories on subCategories.parentCategory = $self;
}

entity Assets: cuid, managed{
    assetTag: String(20);
    description: localized String(500);
    assetCategories: Association to AssetCategories;
    maintenanceLogs : Composition of many MaintenanceLogs on maintenanceLogs.asset = $self;
}

entity MaintenanceLogs: cuid, managed{
    asset: Association to Assets;
    partsCost : Decimal(9,2); 
    laborCost : Decimal(9,2);
    totalCost : Decimal(9,2) = partsCost + laborCost;
}

entity AssetTelemetry{
    key asset : Association to Assets;
    key readTimestamp : Timestamp;
    temperatureCelsius : Decimal(5,2);
}