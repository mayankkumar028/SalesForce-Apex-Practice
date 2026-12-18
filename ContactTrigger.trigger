trigger ContactTrigger on Contact (before insert,before update , after insert, after update) {
    
    if(Trigger.isBefore && Trigger.isInsert){
        //Scenario : 4
        ContactTriggerHandler.autoUpdateConatactDesription(Trigger.new);

        //Scenario : 3
        ContactTriggerHandler.preventDuplicateContacts(Trigger.new);
    }
    if(Trigger.isAfter && Trigger.isInsert){
        //Scenario : 5
        ContactTriggerHandler.updateAccountWhenContactCreated(Trigger.new);
        
    }
    if(Trigger.isBefore && Trigger.isUpdate){
        //Scenario : 8
        ContactTriggerHandler.updateAccountPhoneFromContact(Trigger.new , Trigger.oldMap);
    }

}
