using ProcurementService as service from '../../srv/procurement-service';

annotate service.PurchaseRequisitions with @(
    UI.HeaderInfo : {
        TypeName       : 'Purchase Requisition',
        TypeNamePlural : 'Purchase Requisitions',
        Title          : { Value : prNumber },
        Description    : { Value : title }
    },

    UI.SelectionFields : [ prNumber ],

    UI.LineItem : [
        { $Type : 'UI.DataFieldForAction', Action : 'ProcurementService.markOrdered', Label : 'Mark as Ordered' },
        { Value : prNumber,            Label : 'PR Number' },
        { Value : title,               Label : 'Title' },
        { Value : requester.firstName, Label : 'Requester' },
        { Value : department.name,     Label : 'Department' },
        { Value : totalAmount,         Label : 'Total Amount' },
        { Value : neededBy,            Label : 'Needed By' }
    ],

    UI.Identification : [
        { $Type : 'UI.DataFieldForAction', Action : 'ProcurementService.markOrdered', Label : 'Mark as Ordered' }
    ],

    UI.Facets : [
        { $Type : 'UI.ReferenceFacet', Label : 'General', Target : '@UI.FieldGroup#General' },
        { $Type : 'UI.ReferenceFacet', Label : 'Items',   Target : 'items/@UI.LineItem' },
        { $Type : 'UI.ReferenceFacet', Label : 'History', Target : 'history/@UI.PresentationVariant' }
    ],

    UI.FieldGroup #General : {
        Data : [
            { Value : title,               Label : 'Title' },
            { Value : justification,       Label : 'Justification' },
            { Value : requester.firstName, Label : 'Requester' },
            { Value : department.name,     Label : 'Department' },
            { Value : totalAmount,         Label : 'Total Amount' },
            { Value : currency,            Label : 'Currency' },
            { Value : neededBy,            Label : 'Needed By' }
        ]
    }
);

annotate service.PurchaseRequisitions with {
    prNumber @title : 'PR Number';
};

annotate service.PurchaseRequisitions with @(
    Capabilities.DeleteRestrictions.Deletable : false
);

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
    ],
    UI.PresentationVariant : {
        SortOrder      : [ { Property : createdAt, Descending : false } ],
        Visualizations : [ '@UI.LineItem' ]
    }
);
annotate service.PurchaseRequisitions with {
    status @(
        Common.Text                     : status.name,
        Common.TextArrangement          : #TextOnly,
        Common.ValueListWithFixedValues : true,
        Common.ValueList                : {
            CollectionPath : 'PRStatuses',
            Parameters     : [
                {
                    $Type             : 'Common.ValueListParameterInOut',
                    LocalDataProperty : status_code,
                    ValueListProperty : 'code'
                },
                {
                    $Type             : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'name'
                }
            ]
        }
    );
};