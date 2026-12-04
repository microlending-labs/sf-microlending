# Loan Application: granting administrator access (#13)

Run after the deployment of the Loan_Application__c object and the Loan_Application_Admin permission set. Applies to UAT and production (already done in dev).

1. Setup > Permission Sets > Loan_Application_Admin > Manage Assignments > Add Assignments.
2. Select the users with the System Administrator profile and save.
3. Verify: as one of these users open App Launcher > Loan Applications > New. Both record types, Consumer and Business, are offered. On a saved application of each type every field is shown, and every field except Estimated Monthly Payment can be edited.

Assignments are not metadata and are not deployed, so this step is repeated in every org.