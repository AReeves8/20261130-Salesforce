/**
 * .trigger file - Apex Triggers
 * 
 * DESIGN PATTERN: One Trigger per sObject
 *      - cannot guarentee order of multiple triggers running in response to the same object and DML event
 *      - maintainability
 * 
 * DESIGN PATTERN: Trigger Handlers 
 *      - all trigger logic goes into Apex Classes, NOT IN THE TRIGGER
 *      - only "traffic cop" logic - triggers only determine what Apex class and method to invoke based on the DML event
 *          - some teams take this a step further, and create ".run()" method in the handler that contains the traffic cop logic
 *      - readability and maintainability
 */
trigger CaseTrigger on Case (before insert, before update, after insert, after update) {


    /**
     * Context Variables
     *      - Trigger.operationType: enum of your trigger context
     *      - Trigger.is_____: booleans of if the context is that type or not
     */

    // if(Trigger.isBefore) {
    //     if(Trigger.isInsert) {
    //         // SOME CODE HERE
    //         // pass in trigger.new
    //     }
    //     else if(Trigger.isUpdate) {
    //         // some different code here
    //         // pass in both trigger.new and trigger.oldMap
    //     }
    // }
    // else if(Trigger.isAfter) {
    //     // some more code
    // }


    switch on Trigger.operationType {
        when BEFORE_INSERT {
            CaseTriggerHandler.timestampWorkingStatus(Trigger.new, Trigger.oldMap);
        }
        when BEFORE_UPDATE {
            CaseTriggerHandler.blockReopening(Trigger.new, Trigger.oldMap);
            CaseTriggerHandler.timestampWorkingStatus(Trigger.new, Trigger.oldMap);
        }
        when AFTER_INSERT {
            CaseTriggerHandler.dispatchNewEmergencyTasks(Trigger.new, Trigger.oldMap);
        }
        when AFTER_UPDATE {
            CaseTriggerHandler.dispatchNewEmergencyTasks(Trigger.new, Trigger.oldMap);
        }

    }
}