public class MyCustomClass {

    String Name;
    Integer AccountNumber;
    List<Account> newAccount = new List<Account>();
    Map<Id,Account> newAccountMap = new Map<Id,Account>();
   // List<Account> newList = [Select Id, Name, AccountNumber from Account];
    public static void displayAccountInformation(){
        List<Account> newList = [Select Id, Name, AccountNumber from Account limit 5];
        for(Account acc:newlist){
            System.debug('Account Name'+acc.Name);
            System.debug('Account Number:'+acc.AccountNumber);
                }
    }
}