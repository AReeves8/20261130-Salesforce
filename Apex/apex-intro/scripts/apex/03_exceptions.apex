
// potential expections need to be handled to avoid application crashes

try {
    RentCharge badRent = new RentCharge(-50, null);
} catch(ChargeException e) {
    System.debug('Caught: ' + e.getTypeName() + ' - ' + e.getMessage());
} finally {
    // finally blocks always run
    System.debug('This always executes regardless of if an exception was caught or not');
}


// you can catch multiple exceptions in the same try-catch block. 
// make sure to catch most specific exceptions first and more generic exceptions last

List<Decimal> rents = new List<Decimal>{1234.56, null, 9876.54};

for(Decimal rent : rents) {
    try {
        RentCharge badRent = new RentCharge(rent, Date.newInstance(2027, 1, 1));
    } catch(ChargeException e) {
        System.debug('Skipped Bad Rent: ' + e.getMessage());
    } catch(Exception e) {
        System.debug('Something unexpected occurred.');
    }
}
