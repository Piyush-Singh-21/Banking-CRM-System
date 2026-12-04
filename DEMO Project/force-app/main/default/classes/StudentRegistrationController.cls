public with sharing class StudentRegistrationController {

    public Student__c student { get; set; }
    public List<SelectOption> courseList { get; set; }
    public Id selectedCourseId { get; set; }
    public Decimal fee { get; set; }
    public Decimal duration { get; set; }

    public StudentRegistrationController() {
        student = new Student__c();

        courseList = new List<SelectOption>();
        for (Course__c c : [SELECT Id, Name FROM Course__c]) {
            courseList.add(new SelectOption(c.Id, c.Name));
        }
    }

    public void showDetails() {
        if (selectedCourseId != null) {
            Course__c c = [
                SELECT Fee__c, Duration__c
                FROM Course__c
                WHERE Id = :selectedCourseId
                LIMIT 1
            ];

            fee = c.Fee__c;
            duration = c.Duration__c;
        }
    }

    public PageReference registerStudent() {
        if (selectedCourseId != null) {
            student.Course__c = selectedCourseId;
        }

        insert student;

        ApexPages.addMessage(
            new ApexPages.Message(
                ApexPages.Severity.CONFIRM,
                'Student successfully registered.'
            )
        );

        return null;
    }
}