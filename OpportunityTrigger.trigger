trigger OpportunityTrigger on Opportunity (before insert,after insert , after update , before update) {
    

    
    if(Trigger.isAfter && Trigger.isInsert){
        //Scenario : 7
        OpportunityTriggerHandler.createTask(Trigger.new);
    }
    if(Trigger.isBefore && Trigger.isUpdate){
        //Scenario : 6
        OpportunityTriggerHandler.preventOpportunityStage(Trigger.new , Trigger.oldMap);
    }
    if(Trigger.isAfter && Trigger.isUpdate){
        //Scenario : 7
        OpportunityTriggerHandler.createTask(Trigger.new);
    }
    
    
}
