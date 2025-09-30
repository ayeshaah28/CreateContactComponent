({
    handleClick : function(component, event, helper) {
        var email = component.get("v.email");

        var action = component.get("c.createContactRecord");
        action.setParams({ emailAddress : email });

        action.setCallback(this, function(response) {
            var state = response.getState();
            if(state === "SUCCESS") {
                component.set("v.message", "Contact created successfully: " + response.getReturnValue());
            } else {
                let errors = response.getError();
                let message = (errors && errors[0] && errors[0].message) ? errors[0].message : "Error creating contact";
                component.set("v.message", "Error: " + message);
            }
        });

        $A.enqueueAction(action);
    }
})