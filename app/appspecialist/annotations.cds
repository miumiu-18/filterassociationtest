using appspecialist as service from '../../srv/service';
annotate service.Customers with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : '{i18n>PlanningEntityiD}',
                Value : planningEntityID,
            },
            {
                $Type : 'UI.DataField',
                Label : '{i18n>Industry}',
                Value : industry,
            },
            {
                $Type : 'UI.DataField',
                Label : '{i18n>Customer}',
                Value : name,
            },
            {
                $Type : 'UI.DataField',
                Label : '{i18n>Iae}',
                Value : iae,
            },
            {
                $Type : 'UI.DataField',
                Label : '{i18n>Rbc}',
                Value : rbc,
            },
            {
                $Type : 'UI.DataField',
                Label : '{i18n>Turnover}',
                Value : turnover,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'Customer Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Account Executive',
            ID : 'AccountExecutive',
            Target : '@UI.FieldGroup#AccountExecutive',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'BTP Team',
            ID : 'BTPTeam',
            Target : '@UI.FieldGroup#BTPTeam',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'BDC Team',
            ID : 'BDCTeam',
            Target : '@UI.FieldGroup#BDCTeam',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : '{i18n>Customer}',
            Value : name,
        },
        {
            $Type : 'UI.DataField',
            Label : '{i18n>PlanningEntityId}',
            Value : planningEntityID,
            @UI.Hidden,
        },
        {
            $Type : 'UI.DataField',
            Label : '{i18n>Industry}',
            Value : industry,
        },
        {
            $Type : 'UI.DataField',
            Value : accountExecutive.name,
        },
        {
            $Type : 'UI.DataField',
            Value : mp.name,
            Label : '{i18n>Mp}',
        },
        {
            $Type : 'UI.DataField',
            Value : bdcspecialist.name,
        },
        {
            $Type : 'UI.DataField',
            Value : btpspecialist.name,
        },
        {
            $Type : 'UI.DataField',
            Value : bdccsm.name,
        },
        {
            $Type : 'UI.DataField',
            Value : btpcsm.name,
        },
    ],
    UI.SelectionFields : [
        name,
        accountExecutive.name,
        bdcspecialist.name,
        btpspecialist.name,
        bdccsm.name,
        btpcsm.name,
    ],
    UI.PresentationVariant #vh_Customers_name : {
        $Type : 'UI.PresentationVariantType',
        SortOrder : [
            {
                $Type : 'Common.SortOrderType',
                Property : name,
                Descending : false,
            },
        ],
    },
    UI.FieldGroup #BDCTeam : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : bdcspecialist.name,
            },
            {
                $Type : 'UI.DataField',
                Value : bdccsm.name,
            },
        ],
    },
    UI.FieldGroup #BTPTeam : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : btpspecialist.name,
            },
            {
                $Type : 'UI.DataField',
                Value : btpcsm.name,
            },
        ],
    },
    UI.FieldGroup #AccountExecutive : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : accountExecutive.name,
            },
            {
                $Type : 'UI.DataField',
                Value : mp.name,
                Label : '{i18n>Mp}',
            },
        ],
    },
    UI.HeaderInfo : {
        TypeName : 'Customer',
        TypeNamePlural : 'Customers',
        Title : {
            $Type : 'UI.DataField',
            Value : name,
        },
        TypeImageUrl : 'sap-icon://building',
    },
    UI.FieldGroup #test : {
        $Type : 'UI.FieldGroupType',
        Data : [
        ],
    },
);

annotate service.Customers with {
    accountExecutive @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'AccountsExecutive',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : accountExecutive_ID,
                ValueListProperty : 'ID',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'name',
            },
        ],
    }
};

annotate service.Customers with {
    bdcspecialist @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'Specialists',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : bdcspecialist_ID,
                ValueListProperty : 'ID',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'name',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'specialization_code',
            },
        ],
    }
};

annotate service.Customers with {
    btpspecialist @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'Specialists',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : btpspecialist_ID,
                ValueListProperty : 'ID',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'name',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'specialization_code',
            },
        ],
    }
};

annotate service.Customers with {
    bdccsm @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'Csmanagers',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : bdccsm_ID,
                ValueListProperty : 'ID',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'name',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'specialization_code',
            },
        ],
    }
};

annotate service.Customers with {
    btpcsm @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'Csmanagers',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : btpcsm_ID,
                ValueListProperty : 'ID',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'name',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'specialization_code',
            },
        ],
    }
};

annotate service.Customers with {
    mp @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'Mps',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : mp_ID,
                ValueListProperty : 'ID',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'name',
            },
        ],
    }
};

annotate service.Customers with {
    name @(
        Common.Label : '{i18n>Customer}',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Customers',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : name,
                    ValueListProperty : 'name',
                },
            ],
            PresentationVariantQualifier : 'vh_Customers_name',
        },
        Common.ValueListWithFixedValues : true,
    )
};

annotate service.AccountsExecutive with {
    name @(
        Common.Label : '{i18n>AccountExecutive}',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'AccountsExecutive',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : name,
                    ValueListProperty : 'name',
                },
            ],
            PresentationVariantQualifier : 'vh_AccountsExecutive_name',
        },
        Common.ValueListWithFixedValues : true,
    )
};

annotate service.AccountsExecutive with @(
    UI.PresentationVariant #vh_AccountsExecutive_name : {
        $Type : 'UI.PresentationVariantType',
        SortOrder : [
            {
                $Type : 'Common.SortOrderType',
                Property : name,
                Descending : false,
            },
        ],
    }
);

annotate service.Csmanagers with {
    name @(
        Common.Label : '{i18n>BdcCsm}',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Csmanagers',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : name,
                    ValueListProperty : 'name',
                },
            ],
        },
        Common.ValueListWithFixedValues : true,
    )
};

annotate service.Specialists with {
    name @(
        Common.Label : '{i18n>BdcSpecialist}',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Specialists',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : name,
                    ValueListProperty : 'name',
                },
            ],
        },
        Common.ValueListWithFixedValues : true,
    )
};

annotate service.BDCSpecialists with {
    name @(
        Common.Label : '{i18n>BdcSpecialist}',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'BDCSpecialists',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : name,
                    ValueListProperty : 'name',
                },
            ],
        },
        Common.ValueListWithFixedValues : true,
    )
};

annotate service.BTPSpecialists with {
    name @(
        Common.Label : '{i18n>BtpSpecialist}',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'BTPSpecialists',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : name,
                    ValueListProperty : 'name',
                },
            ],
        },
        Common.ValueListWithFixedValues : true,
    )
};

annotate service.BDCCsmanagers with {
    name @(
        Common.Label : '{i18n>BdcCsm}',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'BDCCsmanagers',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : name,
                    ValueListProperty : 'name',
                },
            ],
        },
        Common.ValueListWithFixedValues : true,
    )
};

annotate service.BTPCsmanagers with {
    name @(
        Common.Label : '{i18n>BtpCsm}',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'BTPCsmanagers',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : name,
                    ValueListProperty : 'name',
                },
            ],
        },
        Common.ValueListWithFixedValues : true,
    )
};

annotate service.Customers with @(
Capabilities: {
   NavigationRestrictions : {
       $Type : 'Capabilities.NavigationRestrictionsType',
       RestrictedProperties : [
           {
               $Type : 'Capabilities.NavigationPropertyRestriction',
               NavigationProperty : DraftAdministrativeData,
               FilterRestrictions : {
                   $Type : 'Capabilities.FilterRestrictionsType',
                   Filterable : false,
               },
           },
       ],
   },
});
annotate service.Customers with {
    turnover @Measures.ISOCurrency : '€'
};

