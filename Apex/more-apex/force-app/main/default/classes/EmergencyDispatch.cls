/**
 * This class is used to create Tasks whenever a Case is marked as High Priority.
 * 
 *      without sharing to ignore any user restrictions and to always view cases and create tasks. 
 */
public without sharing class EmergencyDispatch implements Queueable {

    private final Set<Id> caseIds;

    public EmergencyDispatch(Set<Id> caseIds) {
        this.caseIds = caseIds;
    }
    

    // the method we implement for Queueable. Will be executed as part of post-commit logic.
    public void execute(QueueableContext context) {

        List<Task> dispatchTasks = new List<Task>();
       
        // get up-to-date info on each case that needs a task assigned
        for(Case c : [
            SELECT Id, Subject, Account.Name, Account.OwnerId
            FROM Case
            WHERE Id IN :caseIds and AccountId != null
        ]){
            dispatchTasks.add(
                new Task(
                    // Task subjects are limited to 255 characters
                    Subject = ('EMERGENCY @ ' + c.Account.Name + ': ' + c.Subject).abbreviate(255),  
                    WhatId = c.Id,
                    OwnerId = c.Account.OwnerId,
                    ActivityDate = Date.today(),
                    Priority = 'High',
                    Status = 'Not Started'   
                )
            );
        }

        // bulkification: inserting all records at once
        insert dispatchTasks;
        System.debug('Job ' + context.getJobId() + ' created ' + dispatchTasks.size() + ' task(s).');
    }
}
