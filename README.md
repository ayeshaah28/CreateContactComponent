# Create Contact Component

This project demonstrates a simple Salesforce Lightning Component that creates a Contact and sends a welcome email if the email format ends in '.org'.

## Features
- Input field for email
- Create Contact button
- Validation for verifying email ending with '.org'
- Sends welcome email using a trigger and queueable apex

## How to Use
1. Deploy the component and Apex code to Salesforce.
2. Use the component in a Lightning App.
3. Enter '.org' email and click "Create Contact".

## Components
- Aura Component - 
    * CreateContactComp.cmp
    * CreateContactComp.js
- Apex Trigger - ContactTrigger.trigger
- Apex Classes - 
    * CreateContactController.cls
    * CreateContactControllerTest.cls
    * ContactEmailNotifyJob.cls

## Errors Identified
- Made the aura component available for use.
- Getting error when passing invalid data orand null values. Resolved by adding validations in controller class and adding getError() to catch and display AuraExceptions.
- Duplication check in controller class.
- The email notification are supposed to be send using after trigger rather than before triggers. Also made sure it is bulkified using queueable apex.
- Created test class to ensure code coverage.

## Validations
1. Null values are not accepted
2. Anything other than emails ending in '.org' are not accepted
3. Checked for duplication

## Author
Ayesha Husain
