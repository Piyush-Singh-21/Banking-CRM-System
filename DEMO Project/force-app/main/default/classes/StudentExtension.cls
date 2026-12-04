public class StudentExtension {

    public Student__c student {get;set;}

    public StudentExtension(ApexPages.StandardController sc){

        Id studentId = sc.getId();

        student = [
            SELECT Id, Name, Percentage__c,
                   Course__r.Duration__c
            FROM Student__c
            WHERE Id = :studentId
        ];
    }

    public String getWelcomeMessage(){
        return 'Welcome to ABC Training Institute';
    }

    public String getGrade(){

        Decimal p = student.Percentage__c;

        if(p >= 90)
            return 'A';
        else if(p >= 75)
            return 'B';
        else if(p >= 60)
            return 'C';
        else
            return 'D';
    }

    public String getScholarshipStatus(){

        if(student.Percentage__c >= 85)
            return 'Eligible';
        else
            return 'Not Eligible';
    }

    public String getCourseCategory(){

        if(student.Course__r.Duration__c > 8)
            return 'Advanced';
        else
            return 'Standard';
    }
}