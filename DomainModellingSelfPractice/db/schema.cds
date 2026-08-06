namespace my.flightOperations;
using {cuid, managed} from '@sap/cds/common';

type FlightCode: String(10);

entity Aircraft: cuid, managed{
    model: String;
    capacity: Integer;
    flights: Association to many Flights on flights.aircraft = $self;
}

entity Flights: cuid, managed{
    flightNumber: FlightCode;
    status: String enum{
        SCHEDULED;
        BOARDING;
        DELAYED;
        LANDED;
    } default 'SCHEDULED';
    aircraft: Association to Aircraft;
    bookings: Composition of many Bookings on bookings.parent = $self;
}

entity Bookings: cuid{
    passenger: String;
    seatNumber: String;
    parent: Association to Flights;
}