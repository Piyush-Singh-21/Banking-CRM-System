import { LightningElement } from 'lwc';

export default class CustomerloanCalculator extends LightningElement {
    loanAmount = 0;
    interestRate = 0;
    tenure = 0;

    emi = 0;
    totalInterest = 0;
    totalPayment = 0;
    showResult = false;

    handleLoanAmount(event) {
        this.loanAmount = Number(event.target.value);
    }

    handleInterestRate(event) {
        this.interestRate = Number(event.target.value);
    }

    handleTenure(event) {
        this.tenure = Number(event.target.value);
    }

    calculateEMI() {
        if (this.loanAmount <= 0 || this.interestRate < 0 || this.tenure <= 0) {
            this.showResult = false;
            return;
        }

        const principal = this.loanAmount;
        const monthlyRate = this.interestRate / 100 / 12;
        const months = this.tenure * 12;

        if (monthlyRate === 0) {
            this.emi = principal / months;
        } else {
            this.emi =
                principal *
                monthlyRate *
                Math.pow(1 + monthlyRate, months) /
                (Math.pow(1 + monthlyRate, months) - 1);
        }

        this.totalPayment = this.emi * months;
        this.totalInterest = this.totalPayment - principal;

        this.emi = this.emi.toFixed(2);
        this.totalPayment = this.totalPayment.toFixed(2);
        this.totalInterest = this.totalInterest.toFixed(2);

        this.showResult = true;
    }
}