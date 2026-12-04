public class ContactAfterApex {
    public static void emailUpdate(List<contact> newcontact, Map<Id,Contact> mapContact){
        Set<Id> newEmailContact = new Set<Id>();
        Map<Id,String> oldMapEmailContact = new Map<Id,String>();
        
        //filter contacts records for email field changed
        for(Contact con:newContact){
            Contact oldContact = mapContact.get(con.Id);
            if(con.Email != null && con.Email != oldContact.Email){
                newEmailContact.add(con.Id);
                oldMapEmailContact.put(con.Id,oldcontact.Email);
                
            }
        }
        //Query related records to update
        List<Case> newCase = new List<Case>();
        List<Case> relatedCase = [Select id,
                                 ContactId,
                                 ContactEmail from case where Id IN:newEmailContact];
        //Update the Email
        for(Case c:relatedCase){
            if(oldMapEmailContact.ContainsKey(c.ContactId)){
                newCase.add(c);
            }
        }
        //Update List
        if(!newCase.isEmpty()){
            update newCase;
        }
        system.debug('Email is Updated');
    }
}