public class AccountTriggerHandler {
    
    /*
    Scenario 2: Automatically Set Account Rating             
   Requirement: When a new Account is created:
                If AnnualRevenue > 1000000, set Rating to Hot.
                Otherwise, set Rating to Cold.
    */ 
    public Static void setAccountRatting(List<Account> accountList){
        for(Account acc : accountList){
            if(acc.AnnualRevenue > 1000000){
                acc.Rating = 'Hot';
            }
            else{
                acc.Rating = 'Cold';
            }
        }
    }
    
    
    /*
     Scenario 1: Prevent Account Deletion
    Requirement: Write an Apex Trigger to prevent users from deleting an Account if its Industry is Banking. 
    */ 
    public static void preventBankingAccountDeletion(List<Account> accountlist){
           
        if(accountList == null || accountList.isEmpty()){
             return;
        }
        
        for(Account acc : accountList){
            if(acc.Industry == 'Banking'){
                acc.addError('you cannot delete banking idustry account');
            }
        }
    }
    
    
    /*
     Scenario 10: Prevent Account Deletion With Open Opportunities
     Requirement: Prevent users from deleting an Account if it has any related Opportunities that are not closed.
                  Accounts without open Opportunities should be eligible for deletion.
    */
    public static void preventAccountDeletionWithOpenOpportunities(List<Account> accountList){
        Set<Id> accountId = new Set<Id>();
        for(Account acc : accountList){
            accountId.add(acc.Id);
        }
        
        List<Opportunity> openOpportunity = [SELECT Id , AccountId , StageName
                                             FROM Opportunity 
                                             WHERE AccountId IN : accountId
                                             AND IsClosed = false];
        
        Set<Id> accountWithOpenOpps = new Set<Id>();
        for(Opportunity opp : openOpportunity){
            accountWithOpenOpps.add(opp.AccountId);
        }
        
        for(Account acc : accountList){
            if(accountWithOpenOpps.contains(acc.Id)){
                acc.addError('Account can not be deleted because it has open opportunities');
            }
        }
    }
}
