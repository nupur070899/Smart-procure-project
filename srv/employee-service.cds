using { smartprocure as db } from '../db/schema';

@path: '/employee'
service EmployeeService {
    entity PurchaseRequisitions as projection on db.PurchaseRequisitions;
    entity PRItems              as projection on db.PRItems;

    @readonly entity Departments as projection on db.Departments;
    @readonly entity PRStatuses  as projection on db.PRStatuses;
}