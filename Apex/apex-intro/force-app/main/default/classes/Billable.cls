/**
    interfaces define methods that can be used for a situation, 
    but not the exact implementation of those methods
 */
public interface Billable {

    // all interface methods are implicitly public and abstract
    Decimal getAmount();
    String getDescription();
}