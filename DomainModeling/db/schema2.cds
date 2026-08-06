namespace com.acc.customtype;

type priceDecimal : Decimal(9,2);
type averageDecimal : Decimal(11,1);
type limitDecimal : Decimal(9,2);

type addressType{
    city : String(100);
    street : String(100);
    streetNumber : Integer;
}

entity ProductEntity{
    key productId : String(20);
    productName : String(100);
    supplierCompanyName : String(100);
    supplierAddress : addressType;

    responsibleEmployeeName : String(100);
    responsibleEmployeeAddress : addressType;

    deliveryCustomerName : String(100);
    deliveryCustomerAddress : addressType;
}

entity PharmaProductEntity{
    key id : String(20);
    orderPrice : priceDecimal;
    sellingPrice : priceDecimal;
    averageCount : averageDecimal;
    toxLimit : limitDecimal;
}

entity CustomerEntity{
    key id : String(20);
    name : String(100);
    contact:{
        homepage : String(100);
        email : String(100);
        address : addressType;
    };

    company : String(100);
}