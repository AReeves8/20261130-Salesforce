/**
    Collections - Apex Data Structures

    1. Lists
        - ordered, allow duplicates, indexed
        - array-backed
    2. Sets
        - unordered, not indexed, no duplicates
    3. Maps
        - key, value pairs
        - keys must be unique, values can be dupes

 */

// --- LISTS ---
List<String> propertyCodes = new List<String>();
propertyCodes.add('TNH-246');
propertyCodes.add('APT-303');
propertyCodes.add('SFH-123');
propertyCodes.add('APT-987');
propertyCodes.add('TNH-246');
System.debug(propertyCodes);
propertyCodes.sort();
System.debug(propertyCodes);
System.debug('Size: ' + propertyCodes.size());

// can use array notation to access elements in a List
String firstCode = propertyCodes[0];

// or the .get() method with the index
String secondCode = propertyCodes.get(1);

// find the index of a value with .indexOf()
Integer homeIndex = propertyCodes.indexOf('SFH-123');

System.debug('1st: ' + firstCode + '; 2nd: ' + secondCode + '; 3rd: ' + homeIndex);

// .remove() deletes a value at an index
propertyCodes.remove(2);
System.debug('AFTER REMOVAL: ' + propertyCodes);


// can also use array syntax to create a list
String[] sameCodes = propertyCodes;

// --- FOR LOOPS ---
// enhanced for-loop
for(String str : propertyCodes){
    System.debug(str);
}

// regular for loop
for(Integer i = 0; i < propertyCodes.size(); i++) {
    System.debug(propertyCodes[i]);
}

// --- SETS ---
Set<String> uniqueCodes = new Set<String>();
uniqueCodes.add('TNH-246');
uniqueCodes.add('APT-303');
uniqueCodes.add('SFH-123');
uniqueCodes.add('APT-987');
uniqueCodes.add('TNH-246');

// sets will PRINT sorted, but they are not ACTUALLY sorted on insert
System.debug(uniqueCodes);      
System.debug('Size: ' + uniqueCodes.size());

// --- IF-ELSE STATEMENTS ---
if(!uniqueCodes.contains('APT-303')) {
    uniqueCodes.add('APT-303');
} else if(!uniqueCodes.contains('APT-304')) {
    uniqueCodes.add('APT-304');
} else {
    uniqueCodes.add('APT-305');
}
System.debug(uniqueCodes);

// enhanced for-loops work for sets, but not regular for-loops since they are not indexed
for(String str : uniqueCodes){
    System.debug(str);
}


// --- MAPS ---
Map<String, Property__c> properties = new Map<String, Property__c>();
properties.put('Apartment', new Property__c(
    Market_Rent__c = 1234,
    Name = 'Apartment',
    Square_Feet__c = 1234,
    Rooms__c = 3,
    Property_Type__c = 'Apartment'
));
properties.put('Single-Family Home', new Property__c(
    Market_Rent__c = 1234,
    Name = 'Single-Family Home',
    Square_Feet__c = 1234,
    Rooms__c = 3,
    Property_Type__c = 'Single-Family Home'
));
properties.put('Townhome', new Property__c(
    Market_Rent__c = 1234,
    Name = 'Townhome',
    Square_Feet__c = 1234,
    Rooms__c = 3,
    Property_Type__c = 'Townhome'
));
System.debug(properties);

// .get() to retrieve a value from a map with a given key
System.debug(properties.get('Townhome'));

// .remove() to delete a value
properties.remove('Townhome');

// .keySet() returns a Set of all the keys in the map
for(String propertyType : properties.keySet()){
    System.debug(propertyType);
}

// .values() returns a List of all the values in the map
for(Property__c property : properties.values()){
    System.debug(property);
}

// --- WHILE LOOPS ---
List<String> propertyTypes = new List<String>{'Apartment', 'Single-Family Home', 'Townhome', 'Warehouse'};

Integer i = 0;
while(i < 3) {
    System.debug(propertyTypes[i]);
    i++;
}

i = 0;
do {
    System.debug(propertyTypes[i]);
    i++;
} while(i < 3);

// --- SWITCH STATEMENTS ---
String dayOfWeek = 'Monday';

// switch on most data types except decimals and dates
switch on dayOfWeek {
    when 'Monday', 'Tuesday' {
        // can check for multiple values at once
        System.debug('Ugh i\'m tired');
    }
    when 'Wednesday', 'Thursday' {
        System.debug('Making it through');
    }
    when 'Friday', 'Saturday', 'Sunday' {
        System.debug('WEEKEND IS HERE!!!!');
    }
    when null {
        // checks for nulls
        System.debug('Time is an illusion');
    }
    when else {
        // default value
        System.debug('who even tracks the day of the week anyways?!');
    }
}