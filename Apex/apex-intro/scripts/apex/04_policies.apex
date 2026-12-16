

// .getAll() which can retrieve all values for a Custom Metadata Type
Map<String, Late_Fee_Policy__mdt> policies = Late_Fee_Policy__mdt.getAll();     // key is the developer name

System.debug('--- ALL POLICIES ---');
for(String name: policies.keySet()){
    Late_Fee_Policy__mdt policy = policies.get(name);
    System.debug(policy);
}


Date dueJan1 = Date.newInstance(2027, 1, 1);

// covariance: using a child object as a reference for a parent object type
List<LeaseCharge> charges = new List<LeaseCharge>{
    new RentCharge(2750, dueJan1),
    new LateFeeCharge(2750, 3, 'Townhome', dueJan1),
    new LateFeeCharge(2750, 12, 'Townhome', dueJan1),
    new LateFeeCharge(3400, 10, 'Single-Family Home', dueJan1),
    new LateFeeCharge(2200, 6, 'Apartment', dueJan1)
};

for(LeaseCharge charge: charges){
    System.debug(charge.getDescription());
}