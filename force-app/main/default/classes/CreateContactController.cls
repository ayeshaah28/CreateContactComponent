public with sharing class CreateContactController {
    @AuraEnabled
    public static String createContactRecord(String emailAddress) {

        if (String.isBlank(emailAddress)) {
            throw new AuraHandledException('Email address cannot be empty.');
        }

        if (!emailAddress.toLowerCase().endsWith('.org')) {
            throw new AuraHandledException('Only .org emails are allowed.');
        }

        List<Contact> existingContacts = [SELECT Id FROM Contact WHERE Email = :emailAddress LIMIT 1];

        if (!existingContacts.isEmpty()) {
            throw new AuraHandledException('A contact with this email already exists.');
        }

        Contact c = new Contact(LastName='OrgUser', Email=emailAddress);
        insert c;
        return c.Id;
    }
}