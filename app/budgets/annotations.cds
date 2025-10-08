using PurchaseContractService as service from '../../srv/service';
annotate service.ContractBudgets with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'Contract Number',
                Value : contract.contractNumber,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Contract Description',
                Value : contract.description,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Budget Category',
                Value : category.name,
            },
            {
                $Type : 'UI.DataField',
                Label : 'allocatedAmount',
                Value : allocatedAmount,
                Criticality : {$edmJson: {$If: [{$Gt: [{$Path: 'allocatedAmount'}, 50000]}, 2, 0]}},
            },
            {
                $Type : 'UI.DataField',
                Label : 'spentAmount',
                Value : spentAmount,
            },
            {
                $Type : 'UI.DataField',
                Label : 'remainingAmount',
                Value : remainingAmount,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'Contract Number',
            Value : contract.contractNumber,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Contract Description',
            Value : contract.description,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Budget Category',
            Value : category.name,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Allocated Amount',
            Value : allocatedAmount,
            Criticality : {$edmJson: {$If: [{$Gt: [{$Path: 'allocatedAmount'}, 50000]}, 2, 0]}},
        },
        {
            $Type : 'UI.DataField',
            Label : 'Spent Amount',
            Value : spentAmount,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Remaining Amount',
            Value : remainingAmount,
        },
    ],
);

annotate service.ContractBudgets with {
    contract @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'PurchaseContracts',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : contract_ID,
                ValueListProperty : 'ID',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'contractNumber',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'title',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'description',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'startDate',
            },
        ],
    }
};

annotate service.ContractBudgets with {
    category @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'BudgetCategories',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : category_ID,
                ValueListProperty : 'ID',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'name',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'description',
            },
        ],
    }
};