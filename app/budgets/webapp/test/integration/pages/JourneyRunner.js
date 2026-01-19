sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"purchasecontractmanagement/budgets/budgets/test/integration/pages/ContractBudgetsList",
	"purchasecontractmanagement/budgets/budgets/test/integration/pages/ContractBudgetsObjectPage"
], function (JourneyRunner, ContractBudgetsList, ContractBudgetsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('purchasecontractmanagement/budgets/budgets') + '/test/flpSandbox.html#purchasecontractmanagementbudg-tile',
        pages: {
			onTheContractBudgetsList: ContractBudgetsList,
			onTheContractBudgetsObjectPage: ContractBudgetsObjectPage
        },
        async: true
    });

    return runner;
});

