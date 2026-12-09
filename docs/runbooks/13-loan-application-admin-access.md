# Loan Application: administrator access and layout assignment (ticket #13)

Applies to: UAT and production (already done in DEV). Run after the deployment of the Loan_Application__c object and the Loan_Application_Admin permission set.

## Steps
1. Setup -> Users -> Permission Sets -> Loan Application Admin -> Manage Assignments -> Add Assignments.
2. Select the users with the System Administrator profile -> Assign -> Done.
3. Setup -> Object Manager -> Loan Application -> Page Layouts -> Page Layout Assignment -> Edit Assignment.
4. For the System Administrator profile set: Consumer -> Loan Application Consumer Layout, Business -> Loan Application Business Layout -> Save.

Assignments are not metadata and are not deployed, so these steps are repeated in every org.

## Check
1. Log in as one of these users, App Launcher -> Loan Applications -> New: both record types, Consumer and Business, are offered.
2. Open a saved application of each type: the Consumer record shows "Loan Application Consumer Layout", the Business record shows "Loan Application Business Layout".
3. On both records every field is shown, and every field except Estimated Monthly Payment can be edited.
