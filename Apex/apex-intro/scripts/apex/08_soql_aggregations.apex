
// Aggregate Functions in SOQL

Integer numAccounts = [SELECT COUNT() FROM Account];
System.debug(numAccounts);

// multiple aggreagtes in one query requires AggregateResult object
List<AggregateResult> results = [
    SELECT
        COUNT(Id) properties, 
        MIN(Market_Rent__c) lowest, 
        MAX(Market_Rent__c) highest,
        AVG(Market_Rent__c) average
    FROM Property__c
];

for(AggregateResult ar : results){
    System.debug(ar);
}

System.debug('--- GROUP BY ---');
// GROUP BY also creates an aggreagate result - requires you to use Aggreate Functions. 
// Cannot query for regular fields unless it is what is grouped
List<AggregateResult> properties = [
    SELECT Property_Type__c type, COUNT(Id) total_properties, AVG(Market_Rent__c) average_rent
    FROM Property__c
    GROUP BY Property_Type__c
];

// one AggregateResult per group created by the query
for(AggregateResult ar : properties){
    System.debug(ar);       
}