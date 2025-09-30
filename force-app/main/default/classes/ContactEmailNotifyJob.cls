public class ContactEmailNotifyJob implements Queueable {
    private List<String> conEmails;
    
    public ContactEmailNotifyJob(List<String> conEmails) {
        this.conEmails = conEmails;
    }

    public void execute(QueueableContext context) {
        List<Messaging.SingleEmailMessage> emails = new List<Messaging.SingleEmailMessage>();

        for (String email : conEmails) {
            Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
            mail.setToAddresses(new String[] { email });
            mail.setSubject('Welcome!');
            mail.setPlainTextBody('Thank you for registering!');
            emails.add(mail);
        }

        if (!emails.isEmpty()) {
            Messaging.sendEmail(emails);
        }
    }
}