public class LoanEMICalculator {

    public static Decimal calculateEMI(
        Decimal principal,
        Decimal annualRate,
        Integer tenureYears
    ) {
        // Validate input
        if (principal == null || annualRate == null || tenureYears == null) {
            return 0;
        }

        if (principal <= 0 || annualRate < 0 || tenureYears <= 0) {
            return 0;
        }

        Integer months = tenureYears * 12;

        // Zero interest case
        if (annualRate == 0) {
            return (principal / months).setScale(2);
        }

        Decimal monthlyRate = (annualRate / 100) / 12;

        // Calculate (1 + monthlyRate)^months without Math.pow()
        Decimal factor = 1;

        for (Integer i = 0; i < months; i++) {
            factor = factor * (1 + monthlyRate);
        }

        // EMI formula
        Decimal emi =
            principal *
            monthlyRate *
            factor /
            (factor - 1);

        return emi.setScale(2);
    }
}