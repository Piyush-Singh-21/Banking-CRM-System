public class StudentCustomController {
    //variable to hold the Student values
    public Student__c Stu {get;set;}
    //Constructor to initialize th Student record
    public StudentCustomController(){
        Stu = new Student__c();
    }
    //Action method to save the record to database
    public Pagereference saveStudent(){
        try{
            insert Stu;
            //Redirect the user to record after saving the form
            PageReference pg = new ApexPages.StandardController(Stu).view();
            pg.setRedirect(true);
            return pg;
        }catch (Exception e){
            ApexPages.addMessages(e);
            return null;
        }
    }
}