public class MyCustomContact {

    String Name;
    String Phone;
    List<Contact> newPhone = new List<Contact>();
    Map<Id,Contact> newPhoneMap = new Map<Id,Contact>();
    public static void displayContactInformation(){
        List<Contact> newList = [Select Id, Name, Phone from Contact limit 5];
        for(Contact acc:newlist){
            System.debug('Contact Name:'+acc.Name);
            System.debug('Contact Number:'+acc.Phone);
                }
    }
}