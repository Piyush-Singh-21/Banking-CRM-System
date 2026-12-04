trigger ContactAfterTrigger on Contact (after insert, after delete) {
    Set<Id> accountIds = new Set<Id>();
    if(Trigger.isInsert){
        for(Contact c : Trigger.new){
            if(c.AccountId != null){
                accountIds.add(c.AccountId);
            }
        }
    }
    if(Trigger.isDelete){
        for(Contact c : Trigger.old){
            if(c.AccountId != null){
                accountIds.add(c.AccountId);
            }
        }
    }
    if(!accountIds.isEmpty()){

        Map<Id,Integer> countMap = new Map<Id,Integer>();
        for(AggregateResult ar : [
            SELECT AccountId accId, COUNT(Id) total
            FROM Contact
            WHERE AccountId IN :accountIds
            GROUP BY AccountId
        ]){
            countMap.put(
                (Id)ar.get('accId'),
                (Integer)ar.get('total')
            );
        }
        List<Account> accountsToUpdate = new List<Account>();

        for(Id accId : accountIds){
            Integer total = 0;

            if(countMap.containsKey(accId)){
                total = countMap.get(accId);
            }
            accountsToUpdate.add(
                new Account(
                    Id = accId,
                    Total_Contacts__c = total
                )
            );
        }

        update accountsToUpdate;
    }

    if(Trigger.isInsert){

        List<Task> taskList = new List<Task>();

        for(Contact c : Trigger.new){

            taskList.add(
                new Task(
                    Subject='Welcome Call',
                    Status='Not Started',
                    Priority='Normal',
                    ActivityDate=Date.today().addDays(2),
                    WhoId=c.Id
                )
            );
        }
        insert taskList;
    }
}