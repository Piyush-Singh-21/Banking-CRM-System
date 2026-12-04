trigger StudentEnrollmentTrigger on Student__c (
    after insert,
    after update,
    after delete
) {    
    Set<Id> courseIds = new Set<Id>();
    // INSERT
    if (Trigger.isInsert) {
        for (Student__c student : Trigger.new) {
            if (student.Course__c != null) {
                courseIds.add(student.Course__c);
            }
        }
    }
    // UPDATE
    if (Trigger.isUpdate) {
        for (Student__c student : Trigger.new) {
            Student__c oldStudent = Trigger.oldMap.get(student.Id);

            if (student.Course__c != oldStudent.Course__c) {
                if (oldStudent.Course__c != null) {
                    courseIds.add(oldStudent.Course__c);
                }
                if (student.Course__c != null) {
                    courseIds.add(student.Course__c);
                }
            }
        }
    }
    // DELETE
    if (Trigger.isDelete) {
        for (Student__c student : Trigger.old) {
            if (student.Course__c != null) {
                courseIds.add(student.Course__c);
            }
        }
    }
    if (courseIds.isEmpty()) {
        return;
    }
    // Count students for all affected courses
    Map<Id, Integer> enrollmentCounts = new Map<Id, Integer>();
    for (AggregateResult ar : [
        SELECT Course__c courseId, COUNT(Id) studentCount
        FROM Student__c
        WHERE Course__c IN :courseIds
        GROUP BY Course__c
    ]) {
        enrollmentCounts.put(
            (Id) ar.get('courseId'),
            (Integer) ar.get('studentCount')
        );
    }
    List<Course__c> coursesToUpdate = new List<Course__c>();
    for (Course__c course : [
        SELECT Id, Enrolled_Students__c
        FROM Course__c
        WHERE Id IN :courseIds
    ]) {
        Integer count = enrollmentCounts.containsKey(course.Id)
            ? enrollmentCounts.get(course.Id)
            : 0;
        // Ensure count never becomes negative
        course.Enrolled_Students__c = Math.max(0, count);
        coursesToUpdate.add(course);
    }

    if (!coursesToUpdate.isEmpty()) {
        update coursesToUpdate;
    }
}