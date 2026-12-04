trigger ContactflowTrigger on Contact (after update) {
    if(trigger.isAfter){
        if(trigger.isUpdate){
            ContactAfterApex.emailUpdate(trigger.new,trigger.oldmap);
        }
    }

}