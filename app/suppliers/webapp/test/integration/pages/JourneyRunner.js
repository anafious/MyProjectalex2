sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"purchasecontracts/suppliers/test/integration/pages/SuppliersList",
	"purchasecontracts/suppliers/test/integration/pages/SuppliersObjectPage"
], function (JourneyRunner, SuppliersList, SuppliersObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('purchasecontracts/suppliers') + '/test/flpSandbox.html#purchasecontractssuppliers-tile',
        pages: {
			onTheSuppliersList: SuppliersList,
			onTheSuppliersObjectPage: SuppliersObjectPage
        },
        async: true
    });

    return runner;
});

