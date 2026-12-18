public class ContactTriggerHandler {
    
    /*
      Scenario 4: Automatically Update Contact Description
     Requirement: Whenever a Contact is created, automatically set its Description to:
                  'New Contact Created' 
    */
    public static void autoUpdateConatactDesription(List<Contact> contactList){
        for(Contact con : contactList){
            con.Description = 'New Contact Created';
        }
    }
    
    
    
    
    /*
      Scenario 5: Update Account When Contact Is Created
     Requirement: Whenever a Contact is created under an Account, update the Account Description to:   
                  'A new Contact has been added'       
    */ 
    public static void updateAccountWhenContactCreated(List<Contact> contactList){
        Map<Id,Account> accMap = new Map<Id , Account>();
        for(Contact con : contactList){
            if(con.AccountId != null){
                accMap.put(con.AccountId,new Account(Id = con.AccountId, Description = 'a new contact has been added'));
            }  
        }
        if(!accMap.isEmpty()){
            update accMap.values();
        }
    }
    
    
    
    /*
     Scenario 3: Prevent Duplicate Contacts
    Requirement: Prevent creating a Contact if another Contact already exists with the same email address.
                 The trigger should support multiple Contacts being inserted simultaneously.        
    */
    public static void preventDuplicateContacts(List<Contact> newContactList){
        
                
                if(newContactList == null || newContactList.isEmpty()){
                    return;
                }
                
                
                Set<String> emailSet = new Set<String>();
                for(Contact con : newContactList){
                    if(con.Email != null){
                        emailSet.add(con.Email.toLowerCase());
                    }
                }
                
                  
                Set<String> existingEmails = new Set<String>();
                for(Contact con : [SELECT Email FROM Contact WHERE Email IN :emailSet]){
                    if(con.Email != null){
                        existingEmails.add(con.Email.toLowerCase());
                    }
                }
              
                for(Contact con : newContactList){
                    if(existingEmails.contains(emailSet)){
                        con.Email.addError('This email is already exist');
                    }
                }              
    }


    
    /*
     Scenario 8: Update Account Phone From Contact
    Requirement: Whenever a Contact's Phone is updated, copy the new Phone number to its related Account.
                 Contact must be associated with an Account.
                 Account Phone should only be updated when Contact Phone changes.
    */
    public static void updateAccountPhoneFromContact(List<Contact> contactList , Map<Id,Contact> oldMap){
        
        Map<Id,String> accountPhoneMap = new Map<Id,String>();
        for(Contact c : contactList){
            contact oldCon = oldMap.get(c.Id);
            
            if(c.AccountId != null && c.Phone != oldCon.Phone){
                accountPhoneMap.put(c.AccountId,c.Phone);
            }
        }
         List<Account> AccountToUpdate = new List<Account>();
        for(Id accId : accountPhoneMap.keySet()){
            accountToUpdate.add(new Account(Id=accId,Phone = accountPhoneMap.get(accId)));
        }
        if(!accountToUpdate.isEmpty()){
            update accountToUpdate;
        }
    }
    
    
    /*
     Scenario 9: Maintain Contact Count on Account
    Requirement:Create a custom Number field on Account:
                Total_Contacts__c
                Automatically maintain the total number of Contacts associated with each Account.
                The count should update when:
                A Contact is created.
                A Contact is deleted.
                A deleted Contact is restored.
                A Contact is transferred to another Account.          
    */
    public static void maintainContactCountOnAccount(Map<Id,Contact> newRecordMap){
         
        Set<Id> accountIdSet = new Set<Id>();
        for(Contact c : newRecordMap.values()){
            if(c.AccountId != null){
                accountIdSet.add(c.AccountId);
            }
        }
        
        List<AggregateResult> aggregateList = [SELECT count(Id) totalContact , AccountId
                                               FROM Contact 
                                               WHERE AccountId IN: accountIdSet
                                               GROUP BY AccountId
                                              ];
        
        List<Account> accountListToUpdate = new List<Account>();
        for(AggregateResult ag : aggregateList){
            String accountId = (String)ag.get('AccountId');
            Integer contactCount = (Integer)ag.get('totalContact');
            
            Account accountRecord = new Account();
            accountRecord.Id = accountId;
            accountRecord.Total_Contact__c = contactCount;
            
            accountListToUpdate.add(accountRecord);
        }
        update accountListToUpdate;
        
    }

}
