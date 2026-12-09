# Application parties and required documents: administrator access (ticket #14)

Applies to: UAT, production and every new DEV org (already done in lnd-dev2). Run after the deployment of the Application_Party__c and Required_Document__c objects and the Application_Documents_Access permission set.

## Steps
1. Setup -> Users -> Permission Sets -> Application Documents Access -> Manage Assignments -> Add Assignments.
2. Select the users with the System Administrator profile -> Assign -> Done.

Assignments are not metadata and are not deployed, so these steps are repeated in every org.

## Check
1. Log in as one of these users, App Launcher -> Loan Applications -> open an application: Documents Total, Documents Outstanding, Documents Complete and Guarantee Total are shown.
2. Open an application party and a required document: every new field is shown.
3. On both records every field except the master-detail Loan Application can be edited. The four calculated fields on the application are read-only.
