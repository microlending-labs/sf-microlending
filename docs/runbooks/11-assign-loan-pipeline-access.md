# Assign Loan_Pipeline_Access and set the person account default (ticket #11)

Applies to: UAT, production and any new DEV org.

## Steps
1. Setup -> Users -> Permission Sets -> Loan Pipeline Access -> Manage Assignments -> Add Assignments.
2. Select the System Administrator user(s) who work with leads and loan deals -> Assign -> Done.
3. Setup -> Profiles -> System Administrator -> Record Type Settings -> Accounts -> Edit.
4. Make sure Individual Borrower is in Selected Record Types. Set Person Account Default Record Type to Individual Borrower and keep Business Account Default Record Type as Business Borrower -> Save.

## Check
1. Log in as that user, App Launcher -> All Items -> Leads -> New: Borrower Type, Branch, Requested Amount, Requested Term (Months) and Loan Purpose are shown and editable.
2. App Launcher -> All Items -> Opportunities -> New -> record type Loan Deal: Branch, Requested Amount, Requested Term (Months) and Loan Purpose are shown and editable.
3. Convert an Individual lead: the Record Type of the new account in the dialog is Individual Borrower.
