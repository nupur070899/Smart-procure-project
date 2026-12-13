using { smartprocure as db } from '../db/schema';

@path: '/procurement'
@requires: 'procurement'
service ProcurementService {
    @readonly entity PurchaseRequisitions as projection on db.PurchaseRequisitions
        where status.code = 'APPROVED'
        actions {
            action markOrdered();
        };

    @readonly entity PRItems     as projection on db.PRItems;
    @readonly entity Budgets     as projection on db.Budgets;
    @readonly entity Employees   as projection on db.Employees;
    @readonly entity Departments as projection on db.Departments;
    @readonly entity PRStatuses  as projection on db.PRStatuses;
}