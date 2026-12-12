using { smartprocure as db } from '../db/schema';

@path: '/admin'
service AdminService {
    entity Departments as projection on db.Departments;
    entity Employees   as projection on db.Employees;
}