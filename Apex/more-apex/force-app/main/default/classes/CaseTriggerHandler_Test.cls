/**
 * This class contains unit tests for validating the behavior of Apex classes
 * and triggers.
 *
 * Unit tests are class methods that verify whether a particular piece
 * of code is working properly. Unit test methods take no arguments,
 * commit no data to the database, and are flagged with the testMethod
 * keyword in the method definition.
 *
 * All test methods in an org are executed whenever Apex code is deployed
 * to a production org to confirm correctness, ensure code
 * coverage, and prevent regressions. All Apex classes are
 * required to have at least 75% code coverage in order to be deployed
 * to a production org. In addition, all triggers must have some code coverage.
 * 
 * The @isTest class annotation indicates this class only contains test
 * methods. Classes defined with the @isTest annotation do not count against
 * the org size limit for all Apex scripts.
 *
 * See the Apex Language Reference for more information about Testing and Code Coverage.
 * 
 * --------------------------------------------------------------
 * DESIGN PATTERN: One Test class for each regular class
 *      - common naming convention: the regualr class name with _Test appended.
 * 
 * Should create Positive tests, Negative tests, and Bulk tests for the Salesforce platform.
 */
@IsTest
private class CaseTriggerHandler_Test {


    @TestSetup
    static void createData() {

        // Test Data Factory - a single class that creates test data
        List<Account> accounts = TestDataFactory.createAccounts(5);
        TestDataFactory.createCases(50, accounts[0].Id);
    }



    // Negative Test: you test for the "bad" to occur
    @IsTest
    static void reopeningClosedCaseIsBlocked() {
        
        // SOQL to query the temporary testing database - DOESN'T INTERACT WITH REAL DATABASE
        List<Case> cases = [SELECT Id, Subject, Type, Status FROM Case];
        for(Case c: cases) {
            c.Status = 'Closed';
        }
        update cases;

        // changing a 'closed' status to 'new'
        Case trialCase = cases[0];
        trialCase.Status = 'New';

        
        Test.startTest();   // new context with fresh limits begins
        
        // partial processing so errors comeback as Database.Error instead of an exception
        Database.SaveResult result = Database.update(trialCase, false);

        Test.stopTest();    // new context with fresh limits ends

        // assertions
        //      Assert class - preferred
        //      System.Assert - legacy
        Assert.isFalse(result.isSuccess(), 'Reopening a closed case should fail.');
        Database.Error error = result.getErrors()[0];
        Assert.areEqual(new List<String>{'Status'}, error.getFields(), 'The error should be applied to the Status field.');
        Assert.isTrue(error.getMessage().contains('cannot be re-opened'), 'Unexpected message: ' + error.getMessage());
    }

    @IsTest
    static void highPriorityCaseIsAssignedTask() {
        
        // mock case to work with in the test
        Case testCase = [SELECT Id FROM Case LIMIT 1];
        testCase.Priority = 'High';


        // stopTest will cause your async code to run synchronously
        Test.startTest();

        update testCase;

        // async operations haven't been executed yet.. not until we reach stopTest
        Integer allTasks = [SELECT COUNT() FROM Task];      // async op to create task is queued, but hasn't executed yet
        Assert.areEqual(0, allTasks, 'async op to create task is queued, but has not executed yet');
        
        Test.stopTest();    // stopTest will wait for your async code to finish

        // now the created Task will be in the temp testing database
        List<Task> dispatchedTask = [SELECT Subject, OwnerId, Priority FROM Task WHERE WhatId = :testCase.Id];
        Assert.areEqual(1, dispatchedTask.size(), 'Exactly one task should be created.');
        Assert.isTrue(dispatchedTask[0].Subject.startsWith('EMERGENCY'), 'Unexpected Subject: ' + dispatchedTask[0].Subject);

    }
}