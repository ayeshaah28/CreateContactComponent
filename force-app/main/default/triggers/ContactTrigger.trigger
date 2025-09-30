trigger ContactTrigger on Contact (after insert) {
    List<String> newContactEmails = new List<String>();

    for(Contact c : Trigger.New) {
        if(c.Email != null && c.Email.endsWith('.org')) {
            newContactEmails.add(c.Email);
        }
    }
    
    if (!newContactEmails.isEmpty()) {
        System.enqueueJob(new ContactEmailNotifyJob(newContactEmails));
    }
}