sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"smartprocure/approvals/test/integration/pages/PurchaseRequisitionsList.gen",
	"smartprocure/approvals/test/integration/pages/PurchaseRequisitionsObjectPage.gen"
], function (JourneyRunner, PurchaseRequisitionsListGenerated, PurchaseRequisitionsObjectPageGenerated) {
    'use strict';

    const runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('smartprocure/approvals') + '/test/flp.html#app-preview',
        pages: {
			onThePurchaseRequisitionsListGenerated: PurchaseRequisitionsListGenerated,
			onThePurchaseRequisitionsObjectPageGenerated: PurchaseRequisitionsObjectPageGenerated
        },
        async: true
    });

    return runner;
});

