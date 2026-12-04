@isTest
public class LoanApplicationValidatorTest {

    @isTest
    static void testEMICalculator() {
        Decimal emi = LoanEMICalculator.calculateEMI(
            500000,
            10,
            5
        );

        System.assert(emi > 0, 'EMI should be greater than zero');
    }

    @isTest
    static void testDuplicateApplicationBlocked() {

        Customer__c customer = new Customer__c();

        // Add required Customer fields here if Salesforce requires them.
        insert customer;

        Loan_Application__c firstApplication =
            new Loan_Application__c(
                Customer__c = customer.Id,
                Loan_Amount__c = 500000,
                Interest_Rate__c = 10,
                Tenure__c = 5,
                Application_Status__c = 'Submitted'
            );

        insert firstApplication;

        Test.startTest();

        try {
            Loan_Application__c duplicateApplication =
                new Loan_Application__c(
                    Customer__c = customer.Id,
                    Loan_Amount__c = 600000,
                    Interest_Rate__c = 10,
                    Tenure__c = 5,
                    Application_Status__c = 'Draft'
                );

            insert duplicateApplication;

            System.assert(false,
                'Duplicate active application should have been blocked.'
            );

        } catch (DmlException e) {

            System.assert(
                e.getMessage().contains('already has an active loan application'),
                'Expected duplicate application error.'
            );
        }

        Test.stopTest();
    }
}