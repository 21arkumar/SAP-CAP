using {my.flightOperations as my} from '../db/schema';

service AirlineService{
    @readonly
    entity Aircraft as projection on my.Aircraft;

    entity Flights as projection on my.Flights;

    @insertonly
    entity Bookings as projection on my.Bookings;

    function getAvailableFlights(date: Date) returns many Flights;
}