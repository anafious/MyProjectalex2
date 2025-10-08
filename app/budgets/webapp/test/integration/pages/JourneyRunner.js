sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"purchasecontracts/budgets/test/integration/pages/ContractBudgetsList",
	"purchasecontracts/budgets/test/integration/pages/ContractBudgetsObjectPage"
], function (JourneyRunner, ContractBudgetsList, ContractBudgetsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('purchasecontracts/budgets') + '/test/flpSandbox.html#purchasecontractsbudgets-tile',
        pages: {
			onTheContractBudgetsList: ContractBudgetsList,
			onTheContractBudgetsObjectPage: ContractBudgetsObjectPage
        },
        async: true
    });

    return runner;
});

