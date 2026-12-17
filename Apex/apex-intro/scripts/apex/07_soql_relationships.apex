
System.debug('----- CHILD-TO-PARENT (DOT NOTATION) -----');

// --- CUSTOM RELATIONSHIPS ---
List<Lease__c> leases = [SELECT Id, Name, Property__r.Name, Property__r.Market_Rent__c FROM Lease__c];
System.debug(leases);

// related object fields get stored in their own objects
for(Lease__c lease : leases){
    System.debug('Reference to Parent Object: ' + lease.Property__r);
    System.debug('Value of Parent Field: ' + lease.Property__r.Market_Rent__c);
    System.debug('Id of Parent Object: ' + lease.Property__c);      // just the foreign key stored in the child table
    //System.debug('Id of Parent Object: ' + lease.Property__c.Market_Rent__c);   // compile-time error
}

// --- STANDARD RELATIONSHIPS ---
List<Contact> contacts = [SELECT Id, Name, Account.Name FROM Contact];
for(Contact con : contacts){
    System.debug('Reference to Parent Object: ' + con.Account);
    System.debug('Value of Parent Field: ' + con.Account.Name);
    System.debug('Id of Parent Object: ' + con.AccountId);          // just the foreign key stored in the child table
}



System.debug('----- PARENT-TO-CHILD (SUBQUERY) -----');

// --- CUSTOM RELATIONSHIPS ---
List<Property__c> properties = [
    SELECT Id, Name, (
        SELECT Start_Date__c, End_Date__c
        FROM Leases__r
    ) 
    FROM Property__c
];

// related objects get stored in their own lists
for(Property__c prop: properties) {
    System.debug(prop);

    // list of child objects is __r
    for(Lease__c lease : prop.Leases__r){
        System.debug(lease.Start_Date__c.format() + ' - ' + lease.End_Date__c.format());
    }
}

// --- STANDARD RELATIONSHIPS ---
List<Account> accounts = [
    SELECT Id, Name, (
        SELECT Id, Name
        FROM Contacts
    ) 
    FROM Account
];

// related objects get stored in their own lists
for(Account acc: accounts) {
    System.debug(acc);

    // list of child objects is plural form
    for(Contact con : acc.Contacts){
        System.debug(con.Id + ' - ' + con.Name);
    }
}