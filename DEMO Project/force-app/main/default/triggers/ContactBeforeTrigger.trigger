trigger ContactBeforeTrigger on Contact (before insert) {
    Set<String> emailSet = new Set<String>();
    for(Contact con : Trigger.new){
        if(con.Email != null){
            emailSet.add(con.Email);
        }
    }
    Map<String, Contact> existingEmails = new Map<String, Contact>();
    for(Contact c : [
        SELECT Id, Email
        FROM Contact
        WHERE Email IN :emailSet
    ]){
        existingEmails.put(c.Email, c);
    }
    for(Contact con : Trigger.new){
        if(con.Email != null && existingEmails.containsKey(con.Email)){
            con.addError('A Contact with this email already exists.');
        }
        if(String.isBlank(con.Title)){
            con.Department = 'General';
        }
        else if(con.Title == 'Manager'){
            con.Department = 'Management';
        }
        else if(con.Title == 'Developer'){
            con.Department = 'IT';
        }
        else if(con.Title == 'Tester'){
            con.Department = 'QA';
        }
        else if(con.Title == 'HR'){
            con.Department = 'Human Resources';
        }
        else{
            con.Department = 'General';
        }
    }
}