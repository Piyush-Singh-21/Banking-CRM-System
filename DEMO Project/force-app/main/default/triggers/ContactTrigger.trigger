trigger ContactTrigger on Contact (before insert) {
    if(Trigger.isBefore){
        if(Trigger.isInsert || Trigger.isUpdate){
            contactApexlogic.updateMailingAddress(trigger.new);
        }
    }
}