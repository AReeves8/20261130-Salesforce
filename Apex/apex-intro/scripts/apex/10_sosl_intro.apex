// SOSL

List<List<SObject>> results = [
    FIND 'Emporium'
    IN NAME FIELDS
    RETURNING Property__c(Id, Name, Market_Rent__c WHERE Property_Type__c = 'Apartment'), Account(Id, Name)
];

// can use a nested for loop to process each inner list - *less preferred*
for(List<SObject> result : results){
    for(SObject obj : result) {

        // can use Schema class and/or getDescribe() to find out what type of object it is dynamically
        if(obj.getSObjectType() == Account.getSObjectType()) {
            System.debug('It is an account');
        }
        System.debug(obj);
    }
}

// *more preferred*
// typically, people extract out each list - order will always match the order of the RETURNING clause
List<Property__c> properties = results[0];
List<Account> accounts = results[1]; 




