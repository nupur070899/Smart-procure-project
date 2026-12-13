using { smartprocure as db } from '../db/schema';

@path: '/admin'
service AdminService {
    entity Departments          as projection on db.Departments;
    entity Employees            as projection on db.Employees;
    entity PurchaseRequisitions as projection on db.PurchaseRequisitions;
    entity PRItems              as projection on db.PRItems;
    entity PRStatuses           as projection on db.PRStatuses;
    entity Budgets              as projection on db.Budgets;
    @readonly entity PRHistory as projection on db.PRHistory;
}