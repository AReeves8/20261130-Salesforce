/**
    abstract classes are classes that CAN have abstract methods
        cannot be initialized
        an abstract class does NOT have to implement inherited methods from an interface or abstract class
            you do need to re-declare any mehods if you want further child classes to implement them instead
 */
public abstract with sharing class LeaseCharge implements Billable {
    
    protected final Date dueDate;
    
    // keeping so child classes can provide values, not so objects can be created
    protected LeaseCharge(Date dueDate) {
        if(dueDate == null) {
            throw new ChargeException('Due Date cannot be null');
        }
        this.dueDate = dueDate;
    }

    public abstract Decimal getAmount();
    public abstract String getDescription();

    public Date getDueDate() {
        return dueDate;
    }

    // virtual means that this method CAN be overridden by a child class
    // methods CANNOT be overriden by a child if they are not virtual
    //      all methods are implicitly final without the virtual keyword
    public virtual Boolean isWaivable() {
        return false;
    }
}