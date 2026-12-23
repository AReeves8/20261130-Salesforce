/**
 * 
 * Test Data Factories
 *      - a reuseable place to create test data across many different tests
 *      - annotated with @IsTest so they can be called within a testing context
 *          - also prevents you needing to write tests for it
 */
@IsTest
public class TestDataFactory {

    /**
     * inserts and returns test account data.
     * @param count - number of test accounts to create
     * @return created test accounts
     */
    public static List<Account> createAccounts(Integer count) {
        List<Account> accounts = new List<Account>();
        
        // create records with test data
        for(Integer i = 0; i < count; i++) {
            accounts.add(new Account(
                Name = 'Test Account ' + i,
                AccountNumber = 'TST-' + i,
                Site = 'TestSite.com'
            ));
        }

        // add all created accounts to the Temporary Testing Database
        insert accounts;
        return accounts;
    }

    /**
     * inserts and returns test case data associated to an account
     * @param count - number of test cases to create
     * @param accountId - the account to associate each case to
     * @return created test cases
     */
    public static List<Case> createCases(Integer count, Id accountId) {
        List<Case> cases = new List<Case>();
        
        // create records with test data
        for(Integer i = 0; i < count; i++) {
            cases.add(new Case(
                AccountId = accountId,
                Type = 'Mechanical',
                Subject = 'Kitchen Sink Broken',
                Status = 'New'
            ));
        }

        // add all created accounts to the Temporary Testing Database
        insert cases;
        return cases;
    }
}