namespace my.UniversityEnrollment;
using {cuid, managed} from '@sap/cds/common';

type EmailAddress: String(255);
type CreditValue: Integer;
type GradeCode: String(2);

entity Departments: cuid{
    name: String;
    professors: Association to many Professors on professors.department = $self;
    courses: Association to many Courses on courses.department = $self;
}

entity Professors: cuid, managed{
    name: String;
    email: EmailAddress;
    department: Association to Departments;
}

entity Courses: cuid, managed{
    title: String;
    credits: CreditValue;
    department: Association to Departments;
    professor: Association to Professors;
    topics: Composition of many Topics on topics.courses = $self;
}

entity Topics: cuid{
    weekNumber: Integer;
    description: String;
    courses:  Association to Courses;
}

entity Students: cuid, managed{
    name: String;
    enrollements: Association to many Enrollments on enrollements.student = $self;
}

entity Enrollments: cuid, managed{
    student: Association to Students;
    courses: Association to Courses;
    grade: GradeCode enum{
        A;
        B;
        C;
        D;
        F;
        NA;
    } default 'NA';
}