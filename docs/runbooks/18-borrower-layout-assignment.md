# Ticket 18: assign the borrower page layouts

Applies to: UAT and production (already done in dev).

Page layout assignment is stored in profiles, which are not committed, so it is set by hand after deployment.

## Steps

1. Setup -> Object Manager -> Account -> Page Layouts -> Page Layout Assignment -> Edit Assignment.
2. For System Administrator and the Business Borrower record type, select Business Borrower Layout. Save.
3. Setup -> Object Manager -> Person Account -> Page Layouts -> Page Layout Assignment -> Edit Assignment.
4. For System Administrator and the Individual Borrower record type, select Individual Borrower Layout. Save.

## How to check

Open a business borrower and an individual borrower. On the Related tab, Loan Applications, Loans and Cases are
the first three related lists, in that order.
