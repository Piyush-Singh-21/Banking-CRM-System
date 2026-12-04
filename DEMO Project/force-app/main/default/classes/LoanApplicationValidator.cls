public class LoanApplicationValidator {

    public static void validateDuplicateApplications(
        List<Loan_Application__c> newApplications
    ) {
        Set<Id> customerIds = new Set<Id>();

        // Collect customers from incoming applications
        for (Loan_Application__c application : newApplications) {
            if (application.Customer__c != null) {
                customerIds.add(application.Customer__c);
            }
        }

        if (customerIds.isEmpty()) {
            return;
        }

        // Find existing active applications
        List<Loan_Application__c> existingApplications = [
            SELECT Id, Customer__c, Application_Status__c
            FROM Loan_Application__c
            WHERE Customer__c IN :customerIds
            AND Application_Status__c IN (
                'Draft',
                'Submitted',
                'Under Review',
                'Approved',
                'Disbursed'
            )
        ];

        Set<Id> customersWithActiveApplications = new Set<Id>();

        for (Loan_Application__c application : existingApplications) {
            customersWithActiveApplications.add(application.Customer__c);
        }

        // Prevent duplicate active applications
        for (Loan_Application__c application : newApplications) {
            if (
                application.Customer__c != null &&
                customersWithActiveApplications.contains(application.Customer__c)
            ) {
                application.Customer__c.addError(
                    'This customer already has an active loan application. ' +
                    'Duplicate active applications are not allowed.'
                );
            }
        }
    }
}