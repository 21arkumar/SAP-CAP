using {my.UniversityEnrollment as my} from '../db/schema3';

service AcademicService{
    @requires: 'Admin'
    entity Departments as projection on my.Departments;
    entity Professors as projection on my.Professors;

    entity Courses as projection on my.Courses actions{
        action cancelCourse() returns Boolean;
    };

    action enrollStudents(studentId: UUID, courseId: UUID) returns String;
}