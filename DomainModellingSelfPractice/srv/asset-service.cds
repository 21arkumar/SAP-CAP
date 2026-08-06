using {my.AssetManagement as my} from '../db/schema4';

service AssetManagementService{
    entity MaintenanceLogs as projection on my.MaintenanceLogs{
        *,
        @mandatory
        partsCost,
        @rangeAssertion:[0,10000]
        laborCost
    };

    @restrict: [
        {grant: 'READ', to: 'Technician'},
        {grant: '*', to: 'AssetNabager'},
    ]
    @cds.search: {assetTag, description}
    entity Assets as select from my.Assets actions{
        function getDepreciatedValue(targetYear : Integer) returns Decimal(9,2);
    };

    entity AssetCategories as projection on my.AssetCategories;
    entity AssetTelemetry  as projection on my.AssetTelemetry;


    action scheduleEmergencyMaintenance(assetId : UUID, issueDescription : String) returns Boolean;
}