using EmployeeService as service from '../../srv/employee-service';

annotate service.PurchaseRequisitions with @(
    UI.HeaderInfo : {
        TypeName       : 'Purchase Requisition',
        TypeNamePlural : 'Purchase Requisitions',
        Title          : { Value : prNumber },
        Description    : { Value : title }
    },

    UI.SelectionFields : [ prNumber, status_code ],

    UI.LineItem : [
        { $Type : 'UI.DataFieldForAction', Action : 'EmployeeService.submit', Label : 'Submit' },
        { Value : prNumber,    Label : 'PR Number' },
        { Value : title,       Label : 'Title' },
        { Value : department.name, Label : 'Department' },
        { Value : status.name, Label : 'Status', Criticality : status.criticality },
        { Value : totalAmount, Label : 'Total Amount' },
        { Value : neededBy,    Label : 'Needed By' }
    ],

    UI.Identification : [
        { $Type : 'UI.DataFieldForAction', Action : 'EmployeeService.submit', Label : 'Submit' }
    ],

    UI.Facets : [
        { $Type : 'UI.ReferenceFacet', Label : 'General', Target : '@UI.FieldGroup#General' },
        { $Type : 'UI.ReferenceFacet', Label : 'Items',   Target : 'items/@UI.LineItem' },
        { $Type : 'UI.ReferenceFacet', Label : 'History', Target : 'history/@UI.PresentationVariant' }
    ],

    UI.FieldGroup #General : {
        Data : [
            { Value : title,           Label : 'Title' },
            { Value : justification,   Label : 'Justification' },
            { Value : department.name, Label : 'Department' },
            { Value : status.name,     Label : 'Status' },
            { Value : totalAmount,     Label : 'Total Amount' },
            { Value : currency,        Label : 'Currency' },
            { Value : neededBy,        Label : 'Needed By' },
            { Value : rejectionReason, Label : 'Rejection Reason' }
        ]
    }
);

annotate service.PurchaseRequisitions with {
    prNumber    @title : 'PR Number';
    status      @title : 'Status';
};

annotate service.PRItems with @(
    UI.LineItem : [
        { Value : itemNo,      Label : 'Item' },
        { Value : description, Label : 'Description' },
        { Value : quantity,    Label : 'Quantity' },
        { Value : unit,        Label : 'Unit' },
        { Value : unitPrice,   Label : 'Unit Price' },
        { Value : netAmount,   Label : 'Net Amount' }
    ]
);

annotate service.PRHistory with @(
    UI.LineItem : [
        { Value : createdAt,       Label : 'When' },
        { Value : createdBy,       Label : 'Who' },
        { Value : fromStatus.name, Label : 'From' },
        { Value : toStatus.name,   Label : 'To' },
        { Value : comment,         Label : 'Comment' }
    ]
);

annotate service.PRHistory with @(
    UI.PresentationVariant : {
        SortOrder      : [ { Property : createdAt, Descending : false } ],
        Visualizations : [ '@UI.LineItem' ]
    }
);

annotate service.PurchaseRequisitions with @(
    Capabilities.DeleteRestrictions.Deletable : false
);

annotate service.PurchaseRequisitions with actions {
    submit @(
        Core.OperationAvailable : {
            $edmJson : { $Eq : [ { $Path : 'in/status_code' }, 'DRAFT' ] }
        }
    );
};

annotate service.PRStatuses with @cds.odata.valuelist;

annotate service.PRStatuses with {
    code @title : 'Status Code';
    name @title : 'Status';
};

annotate service.PurchaseRequisitions with {
    status @(
        Common.Text                     : status.name,
        Common.TextArrangement          : #TextOnly,
        Common.ValueListWithFixedValues : true
    );
};