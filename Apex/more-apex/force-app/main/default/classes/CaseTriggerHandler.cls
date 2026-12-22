public with sharing class CaseTriggerHandler {
    

    /**
     * block records from being re-opened
     *      closed cases should stay closed and instead a new case should be created
     */
    public static void blockReopening(List<Case> newCases, Map<Id, Case> oldMap){

        // Trigger.new and Trigger.old will contain the same records, but NOT in the same order. so they're hard to compare. 
        // but since we have record IDs in Trigger.New, then we can easily lookup the record in its old state with oldMap

        for(Case c : newCases) {

            // retrieve previous version of record before the DML event
            Case priorValues = oldMap.get(c.Id);

            // isClosed is set automatically by Salesforce at an ambiguous point in the Save Order of Execution
            if(priorValues.isClosed && c.Status != priorValues.Status){
                
                // addError can be applied to ANY object or field and it will display an error message out to the Salesforce UI
                // addError also stops the Apex Transaction from continuing
                c.Status.addError('This case is closed and cannot be re-opened. Create a new Case instead.');
            }
        }

    }


    /**
     * timestamp when work begins on the case
     *      find when the case's status first changes to working
     *          update a timestamp on the record
     *      only update records that were NOT being worked previously
     */
    public static void timestampWorkingStatus(List<Case> newCases, Map<Id, Case> oldMap){

        for(Case c : newCases) {
            
            // if oldMap is null, then that means you're on an Insert operation
            Boolean wasWorking = oldMap != null && oldMap.get(c.Id).Status == 'Working';

            // only update status if the case is working now and it wasn't previously
            if(c.Status == 'Working' && !wasWorking){

                // in a before trigger, you can modify the records directly and have them get saved to the database
                // in an after trigger, you'd have to do a DML statement to see changes persist.
                c.Work_Started_At__c = System.now();
            }
        }
    }


    /**
     * dispatching tasks for high priority cases
     */
    public static void dispatchNewEmergencyTasks(List<Case> newCases, Map<Id, Case> oldMap){
        Set<Id> emergencyCaseIds = new Set<Id>();

        for(Case c : newCases) {
            
            // if oldMap is null, then that means you're on an Insert operation
            Boolean wasHigh = oldMap != null && oldMap.get(c.Id).Priority == 'High';

            // only create tasks for high priority cases that are NOT closed
            if(c.Priority == 'High' && !wasHigh && !c.isClosed){
                emergencyCaseIds.add(c.Id);
            }
        }

        if(!emergencyCaseIds.isEmpty()) {
            System.enqueueJob(new EmergencyDispatch(emergencyCaseIds));
        }
    }

} 