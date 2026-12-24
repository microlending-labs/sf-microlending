# Loan servicing cases and credit reports: administrator access (ticket #17)

## Applies to

- UAT: required
- Production: required
- New DEV orgs: required

Run after the deployment of the Case fields, the Loan_Servicing record type, the Credit_Report__c object and the Loan_Servicing_Access and Credit_Report_Raw_Response_Access permission sets.

## Steps

1. Setup -> Users -> Permission Sets -> Loan Servicing Access -> Manage Assignments -> Add Assignments.
2. Select the users with the System Administrator profile -> Assign -> Done.
3. Setup -> Users -> Permission Sets -> Credit Report Raw Response Access -> Manage Assignments -> Add Assignments -> select the users who need the full bureau response (including the System Administrator) -> Assign -> Done.
4. Setup -> Object Manager -> Case -> Page Layouts -> Page Layout Assignment -> Edit Assignment.
5. In the row of the Loan Servicing record type, select Loan Servicing Layout for the System Administrator profile -> Save.

Permission set assignments and page layout assignments by profile are not deployed, because profiles are not committed. These steps are repeated in every org.

## Check

1. Log in as one of these users, App Launcher -> Cases -> New -> Loan Servicing: the form shows Category, Loan, Disputed Payment, Requested Payment Holiday (Months) and Resolution, and they can be edited.
2. Open the Status list of a new Loan Servicing case: the process values are New, In Progress, Waiting for Customer, Resolved and Closed.
3. Open a credit report: Subject, Report Date, Bureau Score, Open Loans, Total Debt, Delinquencies (24 Months) and Raw Response can be edited; Loan Application and Credit Report Name are read-only.
4. Open a loan application: Latest Bureau Score can be edited and the Credit Reports related list shows the report date and the bureau score.