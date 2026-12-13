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

entity PRStatuses {
    key code    : String(20);
    name        : String(50);
    criticality : Integer;
}

entity PurchaseRequisitions : cuid, managed {
    prNumber      : String(20);
    title         : String(100) @mandatory;
    requester     : Association to Employees;
    department    : Association to Departments;
    status        : Association to PRStatuses default 'DRAFT';
    currency      : String(3) default 'INR';
    totalAmount   : Decimal(15,2);
    neededBy      : Date;
    justification   : String(500);
    rejectionReason : String(500);
    items         : Composition of many PRItems on items.pr = $self;
     history       : Composition of many PRHistory on history.pr = $self;
}

entity PRItems : cuid {
    pr          : Association to PurchaseRequisitions;
    itemNo      : Integer;
    description : String(200)  @mandatory;
    quantity    : Decimal(13,3) @mandatory;
    unit        : String(10) default 'EA';
    unitPrice   : Decimal(15,2) @mandatory;
    netAmount   : Decimal(15,2);
}

entity Budgets : cuid, managed {
    department      : Association to Departments;
    fiscalYear      : Integer       @mandatory;
    allocatedAmount : Decimal(15,2) @mandatory;
    reservedAmount  : Decimal(15,2) default 0;
    consumedAmount  : Decimal(15,2) default 0;
    availableAmount : Decimal(15,2) = allocatedAmount - reservedAmount - consumedAmount;
}

entity PRHistory : cuid, managed {
    pr         : Association to PurchaseRequisitions;
    fromStatus : Association to PRStatuses;
    toStatus   : Association to PRStatuses;
    comment    : String(500);
}