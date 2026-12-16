# Payments: administrator access (ticket #16)

## Applies to

- UAT: required
- Production: required
- New DEV orgs: required

Run after the deployment of the Payment__c and Payment_Allocation__c objects and the Payments_Access permission set.

## Steps
1. Setup -> Users -> Permission Sets -> Payments Access -> Manage Assignments -> Add Assignments.
2. Select the users with the System Administrator profile -> Assign -> Done.

Assignments are not metadata and are not deployed, so these steps are repeated in every org.

## Check
1. Log in as one of these users, App Launcher -> Payments: the Payments tab opens.
2. Open a payment: Loan, Amount, Payment Date, Channel, External Reference, Status, Allocated Amount and Unallocated Amount are shown. Amount, Payment Date, Channel, External Reference and Status can be edited; Loan, Allocated Amount and Unallocated Amount are read-only.
3. Open an allocation: Principal Amount, Interest Amount and Penalty Amount can be edited; Total is shown and read-only.
4. Open an installment and its loan: Principal Paid, Interest Paid, Penalty Paid and Outstanding (installment), Total Principal Paid, Total Interest Paid and Outstanding Principal (loan) are shown and read-only.