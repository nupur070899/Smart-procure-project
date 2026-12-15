sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"smartprocure/myrequests/test/integration/pages/PurchaseRequisitionsList.gen",
	"smartprocure/myrequests/test/integration/pages/PurchaseRequisitionsObjectPage.gen"
], function (JourneyRunner, PurchaseRequisitionsListGenerated, PurchaseRequisitionsObjectPageGenerated) {
    'use strict';

    const runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('smartprocure/myrequests') + '/test/flp.html#app-preview',
        pages: {
			onThePurchaseRequisitionsListGenerated: PurchaseRequisitionsListGenerated,
			onThePurchaseRequisitionsObjectPageGenerated: PurchaseRequisitionsObjectPageGenerated
        },
        async: true
    });

    return runner;
});

