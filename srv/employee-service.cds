using { smartprocure as db } from '../db/schema';

@path: '/employee'
@requires: 'employee'
service EmployeeService {
    entity PurchaseRequisitions as projection on db.PurchaseRequisitions actions {
        action submit() returns PurchaseRequisitions;
    };
    entity PRItems              as projection on db.PRItems;

    @readonly entity Departments as projection on db.Departments;
    @readonly entity PRStatuses  as projection on db.PRStatuses;
    @readonly entity PRHistory   as projection on db.PRHistory;
}

annotate EmployeeService.PurchaseRequisitions with @(restrict : [
    {
        grant : 'CREATE',
        to    : 'employee'
    },
    {
        grant : [ 'READ', 'submit' ],
        to    : 'employee',
        where : 'requester_ID = $user.employeeId'
    }
]);

annotate EmployeeService.PRItems with @(restrict : [
    {
        grant : 'READ',
        to    : 'employee',
        where : 'pr.requester_ID = $user.employeeId'
    }
]);

annotate EmployeeService.PRHistory with @(restrict : [
    {
        grant : 'READ',
        to    : 'employee',
        where : 'pr.requester_ID = $user.employeeId'
    }
]);