public class OpportunityTriggerHandler {
    
    /*  
     Scenario 7: Create a Task When Opportunity Is Won
    Requirement: Whenever an Opportunity Stage changes to Closed Won.
    */ 
    public static void createTask(List<Opportunity> opportunityList){
          
            List<Task> task = new List<Task>();
            for(Opportunity opp : opportunityList){
                if(opp.StageName == 'Closed Won'){
                    Task t = new Task();
                    t.Subject = 'Follow Up Test Task';
                    t.WhatId = opp.Id;
                    task.add(t);
                }
            }  
            insert task;
            }
    
    
    
    /*
     Scenario 6: Prevent Opportunity Stage Changes
    Requirement: If an Opportunity Stage is already Closed Won, prevent users from changing it to another stage.
                 Other Opportunity updates should be allowed.
    */
    public static void preventOpportunityStage(List<Opportunity> newList , Map<Id,Opportunity> oldMap ){
        for(Opportunity op : newList){
            Opportunity oldOp = oldMap.get(op.Id);
            
            if(oldOp.StageName == 'Closed Won' && op.StageName != 'Closed Won'){
                op.StageName.addError('once an opportunity is closed won its stage connot changed');
            }
        }
    }
}
