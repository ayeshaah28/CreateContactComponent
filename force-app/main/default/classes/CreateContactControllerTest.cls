@isTest
public class CreateContactControllerTest {
    @isTest
    static void testCreateContactWithOrgEmail() {
        String testEmail = 'testuser@domain.org';
        Test.startTest();
        String contactId = CreateContactController.createContactRecord(testEmail);
        Test.stopTest();

        Contact con = [SELECT Id, Email FROM Contact WHERE Id = :contactId];
        System.assertNotEquals(null, con);
        System.assertEquals(testEmail, con.Email);
    }

    @isTest
    static void testCreateContactWithInvalidEmail() {
        String testEmail = 'testuser@domain.com';
        Test.startTest();
        try {
            CreateContactController.createContactRecord(testEmail);
            System.assert(false, 'Expected exception for invalid email');
        } catch (AuraHandledException e) {
            System.assert(true, 'Caught expected AuraHandledException');
        }
        Test.stopTest();
    }

    @isTest
    static void testCreateContactWithNullEmail() {
        Test.startTest();
        try {
            CreateContactController.createContactRecord('');
            System.assert(false, 'Expected Exception for blank email');
        } catch (AuraHandledException e) {
            System.assert(true, 'Caught expected AuraHandledException');
        }
        Test.stopTest();
    }

    @isTest
    static void testCreateContactWithDuplicateEmail() {
        String testEmail = 'testuser123@domain.org';
        Contact existing = new Contact(LastName = 'Test', Email = testEmail);
        insert existing;

        Test.startTest();
        try {
            CreateContactController.createContactRecord(testEmail);
            System.assert(false, 'Expected exception for existing email');
        } catch (AuraHandledException e) {
            System.assert(true, 'Caught expected AuraHandledException');
        }
        Test.stopTest();
    }

}