namespace smartprocure;

using {cuid,managed} from '@sap/cds/common';

entity Departments : cuid , managed{
    code : String(10) @mandatory;
    name : String(100) @mandatory;
    costCenter : String(20);
}

entity Employees: cuid,managed{
    employeeId: String(20) @mandatory;
    firstName : String(50) @mandatory;
    lastName   : String(50)  @mandatory;
    email      : String(100);
    jobTitle   : String(50);
    department : Association to Departments;
    manager    : Association to Employees;
}