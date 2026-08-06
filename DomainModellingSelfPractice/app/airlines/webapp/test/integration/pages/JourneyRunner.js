sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"airlines/test/integration/pages/AircraftList.gen",
	"airlines/test/integration/pages/AircraftObjectPage.gen",
	"airlines/test/integration/pages/FlightsObjectPage.gen"
], function (JourneyRunner, AircraftListGenerated, AircraftObjectPageGenerated, FlightsObjectPageGenerated) {
    'use strict';

    const runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('airlines') + '/test/flp.html#app-preview',
        pages: {
			onTheAircraftListGenerated: AircraftListGenerated,
			onTheAircraftObjectPageGenerated: AircraftObjectPageGenerated,
			onTheFlightsObjectPageGenerated: FlightsObjectPageGenerated
        },
        async: true
    });

    return runner;
});

