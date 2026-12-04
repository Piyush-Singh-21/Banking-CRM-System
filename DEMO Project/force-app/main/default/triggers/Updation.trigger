trigger Updation on Contact (before insert, before update) {
    for(Contact con : Trigger.new) {
        // Check if Lead Source is Web
        if(con.LeadSource == 'Web') {
            // Auto-check the Do Not Call checkbox
            con.DoNotCall = true;
        }
    }
}