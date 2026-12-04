@IsTest
private class StudentEnrollmentTriggerTest {
    @TestSetup
    static void setupData() {
        Course__c course1 = new Course__c(
            Name = 'Computer Science'
        );
        Course__c course2 = new Course__c(
            Name = 'Information Technology'
        );
        insert new List<Course__c>{course1, course2};
    }
    @IsTest
    static void testInsertStudents() {
        List<Course__c> courses = [
            SELECT Id, Enrolled_Students__c
            FROM Course__c
            ORDER BY Name
        ];
        Student__c s1 = new Student__c(
            Name = 'Student One',
            Course__c = courses[0].Id
        );
        Student__c s2 = new Student__c(
            Name = 'Student Two',
            Course__c = courses[0].Id
        );
        insert new List<Student__c>{s1, s2};
        Course__c updatedCourse = [
            SELECT Enrolled_Students__c
            FROM Course__c
            WHERE Id = :courses[0].Id
        ];

        System.assertEquals(
            2,
            updatedCourse.Enrolled_Students__c
        );
    }
    @IsTest
    static void testCourseChange() {

        List<Course__c> courses = [
            SELECT Id
            FROM Course__c
            ORDER BY Name
        ];

        Student__c student = new Student__c(
            Name = 'Transfer Student',
            Course__c = courses[0].Id
        );
        insert student;
        student.Course__c = courses[1].Id;
        update student;
        Map<Id, Course__c> updatedCourses =
            new Map<Id, Course__c>([
                SELECT Id, Enrolled_Students__c
                FROM Course__c
                WHERE Id IN :courses
            ]);

        System.assertEquals(
            0,
            updatedCourses.get(courses[0].Id).Enrolled_Students__c
        );

        System.assertEquals(
            1,
            updatedCourses.get(courses[1].Id).Enrolled_Students__c
        );
    }
    @IsTest
    static void testDeleteStudent() {

        Course__c course = [
            SELECT Id
            FROM Course__c
            LIMIT 1
        ];

        Student__c student = new Student__c(
            Name = 'Delete Student',
            Course__c = course.Id
        );

        insert student;

        delete student;
        Course__c updatedCourse = [
            SELECT Enrolled_Students__c
            FROM Course__c
            WHERE Id = :course.Id
        ];

        System.assertEquals(
            0,
            updatedCourse.Enrolled_Students__c
        );
    }


    @IsTest
    static void testBulkInsert() {
        Course__c course = [
            SELECT Id
            FROM Course__c
            LIMIT 1
        ];
        List<Student__c> students =
            new List<Student__c>();
        for (Integer i = 0; i < 50; i++) {
            students.add(
                new Student__c(
                    Name = 'Bulk Student ' + i,
                    Course__c = course.Id
                )
            );
        }
        Test.startTest();
        insert students;
        Test.stopTest();
        Course__c updatedCourse = [
            SELECT Enrolled_Students__c
            FROM Course__c
            WHERE Id = :course.Id
        ];

        System.assertEquals(
            50,
            updatedCourse.Enrolled_Students__c
        );
    }
}