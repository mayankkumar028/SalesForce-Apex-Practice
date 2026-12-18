trigger AccountTrigger on Account (before insert,before update) {
    
    if(Trigger.isBefore && (Trigger.isInsert || Trigger.isUpdate)){
        //Scenario : 2
        AccountTriggerHandler.setAccountRatting(Trigger.new);   
    }
   
    else if(Trigger.isBefore && Trigger.isDelete){
        //Scenario : 1
        AccountTriggerHandler.preventBankingAccountDeletion(Trigger.new);

        //Scnario : 10
        AccountTriggerHandler.preventAccountDeletionWithOpenOpportunities(Trigger.new);
    }
    
    
}
