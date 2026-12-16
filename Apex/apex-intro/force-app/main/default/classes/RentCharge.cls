
/**
    with sharing - this class should respect the sharing settings of your org
    without sharing - this class should NOT respect the sharing settings of your org
    inherited sharing - this class will respect or ignore sharing settings based on the calling context
    default (nothing specified) - same as inherited sharing 
 */

public with sharing class RentCharge extends LeaseCharge{

    /**
        Access Modifiers
            private (default) - this class only
            protected - this class and any child classes
            public - any code within this namespace  
            global - any code, in ANY namespace 

        final needs to be given a value at declaration or inside the constructor
     */
    private final Decimal monthlyRent;

    /**
        constructor
        @param monthlyRent - the rent to charge per month
        @param dueDate - the date the rent is due to be charged
    */
    public RentCharge(Decimal monthlyRent, Date dueDate) {
        // super() calls a constructor in the parent class
        // this() calls another constructor in the current class
        // can only use up to one in a constructor and it has to be the first line
        super(dueDate);
        
        if(monthlyRent == null || monthlyRent <= 0){
            throw new ChargeException(Label.Non_Negative_Error_Message);    // using value from custom label
        }
        this.monthlyRent = monthlyRent;
    }

    /**
        getter
        @return montlyRent - the rent to charge per month
     */
    // override is needed to implement methods from a parent class
    public override Decimal getAmount() {
        return monthlyRent;
    }

    /**
        getter
        @return string describing when the due date is
     */
    public override String getDescription() {
        return 'Rent is due ' + dueDate.format();
    }
}