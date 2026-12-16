
/**

    .apex - Execute Anonymous files
    .cls - Apex Classes


    Execute Anonymous - runs inside your org without any regard to a user's access levels
        - does not work in a production org

*/

// print 
System.debug('hello, world');


// primitive data types
String name = 'Austin Reeves';                          // strings use single quotes
Integer bedrooms = 3;
Decimal monthlyRent = 800.53;                           // more exact than Double - used for currencies
Double squareFeet = 1652.93;                            // floating point numbers
Long propertyValueCents = 987654321L;                   // 64-bit numbers. need 'L'at the end when used
Boolean isFurnished = true;                             // true / false
Date leaseStart = Date.newInstance(2027, 2, 1);         // year, month, day - February 1, 2027
Datetime inspectionAt = Datetime.now();                 // stored as GMT and auto-converted to the running user's timezone
Time quietHoursStart = Time.newInstance(22, 0, 0, 0);   // hours, minutes, seconds, milliseconds - 10:00 pm
Id propertyId = 'a00gK00001aDl5VQAS';                   // wrap raw IDs in single quotes

// non-primitive data types are sObjects
Account acc = new Account();
Property__c property = new Property__c();

// constructors for objects require you to specify the field you're assigning the value to
Property__c property2 = new Property__c(
    Market_Rent__c = monthlyRent,
    Name = 'Dev Test Property',
    Square_Feet__c = squareFeet,
    Rooms__c = bedrooms,
    Property_Type__c = 'Apartment'
);

// ALL primitive variables default to 'null'
Integer num;
System.debug(num);              // null
System.debug(bedrooms);         // 3
System.debug(acc);              // empty object
System.debug(property2);        // object with values

// Apex is case-insensitive - the following code is BAD PRACTICE
property__c property3 = new property__c(
    market_rent__c = monthlyRent,
    name = 'Dev Test Property 3',
    square_feet__c = squareFeet,
    rooms__C = bedrooms,
    property_Type__C = 'Apartment'
);
System.debug(property3);


// static and final keywords
// final - value cannot be re-assigned once declared
final Integer NUM_ROOMS = 4;    
//NUM_ROOMS = 5;
System.debug(NUM_ROOMS);

// static - every instance will reference the same point in memory
static Integer num1 = 12;