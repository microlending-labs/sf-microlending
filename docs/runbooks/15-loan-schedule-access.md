# 15 Loan schedule access

## Applies to

- UAT: required
- Production: required
- New DEV orgs: required
- lnd-dev2: already done

## Steps

1. Setup -> Users -> Permission Sets -> Loan_Schedule_Access -> Manage Assignments -> Add Assignments.
2. Select the users with the System Administrator profile -> Next -> Assign -> Done.

## How to check

1. Log in as a System Administrator and open a loan (App Launcher -> Loans).
2. Every new field is shown; the fields the system does not calculate can be edited (master-detail and formula/roll-up fields are read-only).
3. Open an installment: Sequence, Due Date, Principal Due, Interest Due and Status can be edited.
