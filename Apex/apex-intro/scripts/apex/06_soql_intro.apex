
// SOQL queries will return a List<> of the object you retrieved
// wrap your SOQL query in square brackets
List<Account> accounts = [
    SELECT Id, Name, TickerSymbol 
    FROM Account 
    WHERE TickerSymbol != NULL
];

for(Account a : accounts) {
    System.debug(a);
}

// alternatively, you can use Database.query() and pass in the query as a string. it is *less recommended* however
List<Account> accounts2 = Database.query('SELECT Id, Name, TickerSymbol FROM Account WHERE TickerSymbol != NULL');

for(Account a : accounts2) {
    System.debug(a);
}

// working with strings opens you up to SOQL injection so you need to be VERY CAREFUL using it
String propertyType = 'Apartment\' OR Name != \'';
List<Property__c> apartments = Database.query('SELECT Id, Name FROM Property__c WHERE Property_Type__c LIKE \'' + propertyType + '\'');
for(Property__c prop : apartments) {
    System.debug(prop);
}


// variable binding with :
// automaticallty sanitizes values in variables
List<Property__c> apartments2 = [SELECT Id, Name FROM Property__c WHERE Property_Type__c LIKE :propertyType];
for(Property__c prop : apartments2) {
    System.debug(prop);
}



// SOQL queries don't always have to return a List.. but YOU SHOULD ALWAYS SAVE TO A LIST


// BAD PRACTICE:
Account acc = [
    SELECT Id, Name, TickerSymbol 
    FROM Account 
    WHERE TickerSymbol != NULL
];
System.debug('TICKER CHECK: ' + acc);

// GOOD PRACTICE: BULKIFICATION - write your Apex code to handle BULK amounts of data, even when you don't currently have BULK data
List<Account> accounts = [
    SELECT Id, Name, TickerSymbol 
    FROM Account 
    WHERE TickerSymbol != NULL
];