public with sharing class LateFeeCharge extends LeaseCharge {
    
    private final Decimal overdueAmount;
    private final Integer daysLate;
    private final Late_Fee_Policy__mdt policy;
    
    public LateFeeCharge(Decimal overdueAmount, Integer daysLate, String propertyType, Date dueDate) {
        super(dueDate);

        if(overdueAmount == null || overdueAmount <= 0) {
            throw new ChargeException(Label.Non_Negative_Error_Message);    // using value from custom label
        }
        if(daysLate == null || daysLate <= 0) {
            throw new ChargeException(Label.Non_Negative_Error_Message);    // using value from custom label
        }
        this.overdueAmount = overdueAmount;
        this.daysLate = daysLate;
        policy = policyFor(propertyType);
    }


    public override Decimal getAmount() {
        if(daysLate <= policy.Grace_Period_Days__c) {
            return 0;
        }

        // percent fields come back as whole numbers, not a fraction (5 instead of 0.05)
        Decimal fee = overdueAmount * policy.Late_Fee_Rate__c / 100;
        return Math.min(fee, policy.Maximum_Fee__c);
    }

    public override String getDescription() {
        return 'Late fee is ' + daysLate + ' days overdue.';
    }

    public override Boolean isWaivable() {
        return true;
    }



    public static Late_Fee_Policy__mdt policyFor(String propertyType){

        String defaultName = 'APARTMENT';

        // replacing dashes and spaces from string with underscores using ternary operator
        String developerName = String.isBlank(propertyType) ? defaultName : propertyType.replace('[^A-Za-z0-9]', '_');

        // retrieve Custom Metadata Types with .getInstance()
        Late_Fee_Policy__mdt policyFound = Late_Fee_Policy__mdt.getInstance(developerName);
        if(policyFound == null) {
            policyFound = Late_Fee_Policy__mdt.getInstance(defaultName);
        }

        return policyFound;
    }
}