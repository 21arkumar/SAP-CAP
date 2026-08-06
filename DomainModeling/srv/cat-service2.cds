using {com.acc.customtype as my} from '../db/schema2';

service ProductService2 @(path:'/browse'){
    entity Products as projection on my.ProductEntity;
    entity PharmaProducts as projection on my.PharmaProductEntity;
    entity Customers as projection on my.CustomerEntity;
}