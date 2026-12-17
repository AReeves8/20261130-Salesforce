// Can access Governor Limits Programatically

System.debug('SOQL queries: ' + Limits.getQueries() + ' out of ' + Limits.getLimitQueries());
System.debug('SOQL query rows: ' + Limits.getQueryRows() + ' out of ' + Limits.getLimitQueryRows());
System.debug('Heap Size: ' + Limits.getHeapSize() + ' out of ' + Limits.getLimitHeapSize() + ' bytes');


// ANTI-PATTERN - meaning don't do it
List<Property__c> properties = [SELECT Id FROM Property__c];
for(Property__c prop : properties) {

    // DONT PUT SOQL QUERIES INSIDE OF LOOPS
    Property__c property = [SELECT Name, Market_Rent__c FROM Property__c WHERE Id = :prop.Id];
    System.debug(property);
}

// GOOD ALTERNATIVE - one query outside the loop
Set<Id> propIds = new Set<Id>();
for(Property__c prop : properties) {
    propIds.add(prop.Id);
}
List<Property__c> propertiesFull = [SELECT Name, Market_Rent__c FROM Property__c WHERE Id IN :propIds];



// --- SOQL FOR LOOP ---
// your query will return records in BATCHES of size 200 - help mitigate heap size limit BUT you use more SOQL queries
Integer count = 0;
for(List<Property__c> properties: [SELECT Id FROM Property__c]){
    for(Property__c property: properties){
        // do whatever you want with each property
        count++;
        System.debug(count);
    }
}