using {demo as demoval} from '../db/schema';

service CatalogService @(path: '/browse'){
  entity Books as select from demoval.Books{*};
}