sap.ui.define([
    "sap/ui/core/UIComponent",
    "sap/ui/model/json/JSONModel",
    "appspecialist/model/models"
], (UIComponent, JSONModel, models) => {
    "use strict";

    return UIComponent.extend("appspecialist.Component", {
        metadata: {
            manifest: "json",
            interfaces: [
                "sap.ui.core.IAsyncContentCreation"
            ]
        },

        init() {
            // call the base component's init function
            UIComponent.prototype.init.apply(this, arguments);

            // set the device model
            this.setModel(models.createDeviceModel(), "device");

            // app view model: UI state like headerExpanded
            var oViewModel = new JSONModel({
                headerExpanded: true
            });
            this.setModel(oViewModel, "appView");

            // enable routing
            this.getRouter().initialize();
        }
    });
});
