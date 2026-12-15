using { smartprocure as db } from '../db/schema';

@path: '/manager'
@requires: 'manager'
service ManagerService {
    @readonly entity PurchaseRequisitions as projection on db.PurchaseRequisitions
        where status.code = 'SUBMITTED'
        actions {
            action approve();
            action reject(reason : String);
        };

    @readonly entity PRItems     as projection on db.PRItems;
    @readonly entity Employees   as projection on db.Employees;
    @readonly entity Departments as projection on db.Departments;
    @readonly entity PRStatuses  as projection on db.PRStatuses;
    @readonly entity PRHistory   as projection on db.PRHistory;
}

annotate ManagerService.PurchaseRequisitions with @(restrict : [
    {
        grant : [ 'READ', 'approve', 'reject' ],
        to    : 'manager',
        where : 'requester.manager.ID = $user.employeeId'
    }
]);

annotate ManagerService.PRItems with @(restrict : [
    {
        grant : 'READ',
        to    : 'manager',
        where : 'pr.requester.manager.ID = $user.employeeId'
    }
]);

annotate ManagerService.PRHistory with @(restrict : [
    {
        grant : 'READ',
        to    : 'manager',
        where : 'pr.requester.manager.ID = $user.employeeId'
    }
]);