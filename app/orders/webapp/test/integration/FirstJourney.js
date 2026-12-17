sap.ui.define([
    "sap/ui/test/opaQunit",
    "./pages/JourneyRunner"
], function (opaTest, runner) {
    "use strict";

    function journey() {
        QUnit.module("First journey");

        opaTest("Start application", function (Given, When, Then) {
            Given.iResetMockData({ ServiceUri: "/procurement/" });
            Given.iResetTestData();
            Given.iStartMyApp();
            Then.onThePurchaseRequisitionsListGenerated.iSeeThisPage();
        });


        opaTest("Navigate to ObjectPage", function (Given, When, Then) {
            // Note: this test will fail if the ListReport page doesn't show any data
            
            When.onThePurchaseRequisitionsListGenerated.onFilterBar().iExecuteSearch();
            
            Then.onThePurchaseRequisitionsListGenerated.onTable().iCheckRows();

            When.onThePurchaseRequisitionsListGenerated.onTable().iPressRow(0);
            Then.onThePurchaseRequisitionsObjectPageGenerated.iSeeThisPage();

        });

        opaTest("Teardown", function (Given, When, Then) { 
            // Cleanup
            Given.iTearDownMyApp();
        });
    }

    runner.run([journey]);
});