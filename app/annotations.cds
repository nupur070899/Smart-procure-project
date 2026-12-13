using AdminService as service from '../srv/admin-service';

annotate service.PurchaseRequisitions with {
    prNumber      @title : 'PR Number';
    title         @title : 'Title';
    justification @title : 'Justification';
    totalAmount   @title : 'Total Amount';
    currency      @title : 'Currency';
    neededBy      @title : 'Needed By';
    status     @title : 'Status';
    department @title : 'Department';
    requester  @title : 'Requester';
};

annotate service.PurchaseRequisitions with @(
    UI.HeaderInfo : {
        TypeName       : 'Purchase Requisition',
        TypeNamePlural : 'Purchase Requisitions',
        Title          : { Value : prNumber },
        Description    : { Value : title }
    },

    UI.SelectionFields : [ prNumber, status_code, department_ID ],

    UI.LineItem : [
        { Value : prNumber },
        { Value : title },
        { Value : requester.firstName, Label : 'Requester' },
        { Value : department.name,     Label : 'Department' },
        { Value : status.name, Label : 'Status', Criticality : status.criticality },
        { Value : totalAmount },
        { Value : neededBy }
    ],

       UI.Facets : [
        { $Type : 'UI.ReferenceFacet', Label : 'General', Target : '@UI.FieldGroup#General' },
        { $Type : 'UI.ReferenceFacet', Label : 'Items',   Target : 'items/@UI.LineItem' },
        { $Type : 'UI.ReferenceFacet', Label : 'History', Target : 'history/@UI.LineItem' }
    ],

    UI.FieldGroup #General : {
        Data : [
            { Value : title },
            { Value : justification },
            { Value : requester.firstName, Label : 'Requester' },
            { Value : department.name,     Label : 'Department' },
            { Value : status.name,         Label : 'Status' },
            { Value : totalAmount },
            { Value : currency },
            { Value : neededBy }
        ]
    }
);

annotate service.PRItems with @(
    UI.LineItem : [
        { Value : itemNo },
        { Value : description },
        { Value : quantity },
        { Value : unit },
        { Value : unitPrice },
        { Value : netAmount }
    ]
);

annotate service.PRItems with {
    itemNo      @title : 'Item';
    description @title : 'Description';
    quantity    @title : 'Quantity';
    unit        @title : 'Unit';
    unitPrice   @title : 'Unit Price';
    netAmount   @title : 'Net Amount';
};

annotate service.PurchaseRequisitions with {
    status     @title : 'Status';
    department @title : 'Department';
    requester  @title : 'Requester';
};

annotate service.PRHistory with @(
    UI.LineItem : [
        { Value : createdAt,       Label : 'When' },
        { Value : createdBy,       Label : 'Who' },
        { Value : fromStatus.name, Label : 'From' },
        { Value : toStatus.name,   Label : 'To' },
        { Value : comment,         Label : 'Comment' }
    ]
);