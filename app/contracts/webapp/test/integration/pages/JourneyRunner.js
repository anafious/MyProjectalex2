sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"purchasecontracts/contracts/test/integration/pages/PurchaseContractsList",
	"purchasecontracts/contracts/test/integration/pages/PurchaseContractsObjectPage"
], function (JourneyRunner, PurchaseContractsList, PurchaseContractsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('purchasecontracts/contracts') + '/test/flpSandbox.html#purchasecontractscontracts-tile',
        pages: {
			onThePurchaseContractsList: PurchaseContractsList,
			onThePurchaseContractsObjectPage: PurchaseContractsObjectPage
        },
        async: true
    });

    return runner;
});

