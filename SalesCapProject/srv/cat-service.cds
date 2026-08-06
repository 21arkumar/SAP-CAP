using {my.salesorder as my} from '../db/data-model';

// service CatalogService{
//     entity SalesOrders as projection on my.SalesOrders;
//     entity SalesOrderItems as projection on my.SalesOrderItems;
// }

service SalesOrderService @(
  path: '/SalesOrderService',
  requires: 'authenticated-user'
){
  @(restrict:[
    {
      grant : 'READ',
      to: 'SalesOrderViewer'
    },
    {
      grant: ['READ', 'CREATE', 'UPDATE', 'DELETE'],
      to: 'SalesOrderAdmin',
      where: 'salesOrg = $user.SalesOrgAttribute'
    }
  ])

  entity SalesOrders as projection on my.SalesOrders;
  entity SalesOrderItems as projection on my.SalesOrderItems;

  
}