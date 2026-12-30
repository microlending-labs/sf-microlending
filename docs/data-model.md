# Data model

## Diagram

A solid line is a master-detail relationship, a dashed line is a lookup. Each label names the field.

Individual borrowers are Person Accounts: an `Account` record with the Individual Borrower record type that also
carries the contact fields. Person Account is therefore not a separate entity in the diagram. Of the standard
relationships, only those used by the lending process are shown; record owners and other system links are omitted.

```mermaid
erDiagram
    Account |o..o{ Contact : "AccountId (lookup)"
    Account |o..o{ Opportunity : "AccountId (lookup)"
    Account |o..o{ Case : "AccountId (lookup)"
    Contact |o..o{ Case : "ContactId (lookup)"

    Account |o..o{ Lead : "ConvertedAccountId (lookup)"
    Contact |o..o{ Lead : "ConvertedContactId (lookup)"
    Opportunity |o..o{ Lead : "ConvertedOpportunityId (lookup)"

    Account ||..o{ Loan_Application__c : "Borrower__c (lookup)"
    Loan_Product__c ||..o{ Loan_Application__c : "Loan_Product__c (lookup)"
    Opportunity |o..o{ Loan_Application__c : "Opportunity__c (lookup)"

    Loan_Application__c ||--o{ Application_Party__c : "Loan_Application__c (master-detail)"
    Contact ||..o{ Application_Party__c : "Contact__c (lookup)"
    Loan_Application__c ||--o{ Required_Document__c : "Loan_Application__c (master-detail)"
    Loan_Application__c ||--o{ Credit_Report__c : "Loan_Application__c (master-detail)"
    Contact |o..o{ Credit_Report__c : "Subject__c (lookup)"

    Account ||..o{ Loan__c : "Borrower__c (lookup)"
    Loan_Application__c ||..o{ Loan__c : "Loan_Application__c (lookup)"
    Loan_Product__c ||..o{ Loan__c : "Loan_Product__c (lookup)"

    Loan__c ||--o{ Installment__c : "Loan__c (master-detail)"
    Loan__c ||--o{ Payment__c : "Loan__c (master-detail)"
    Payment__c ||--o{ Payment_Allocation__c : "Payment__c (master-detail)"
    Installment__c ||--o{ Payment_Allocation__c : "Installment__c (master-detail)"

    Loan__c |o..o{ Case : "Loan__c (lookup)"
    Payment__c |o..o{ Case : "Disputed_Payment__c (lookup)"
```

## Custom objects

### Loan_Product__c

A loan offer with its borrower type, interest rate, fees, and amount and term limits. Loan applications and loans
refer to it. The Front Office uses it to choose a product for a borrower.

### Loan_Application__c

A borrower's request for a loan, followed from draft to decision. The Front Office prepares and submits it, and the
reviewer of the application records the decision.

### Application_Party__c

A person taking part in an application, for example a guarantor, with the role and the guarantee amount. The Front
Office maintains it.

### Required_Document__c

A document needed for an application, with its status and received date. The Front Office tracks which documents are
still outstanding.

### Credit_Report__c

A credit bureau result for a person on an application: score, debt, open loans and delinquencies. The people who
assess the application work with it.

### Loan__c

A loan of a borrower with its principal, rate, term, status and days past due. The Front Office uses it to answer
borrower questions and follow up on overdue loans.

### Installment__c

One line of a loan's repayment schedule: the due date and the amounts due and paid. It is used to see what the
borrower has to pay and when. The Front Office works with it when answering borrower questions.

### Payment__c

Money received for a loan, with the date, channel and the unallocated amount. The Front Office uses it to confirm
that a borrower's payment arrived.

### Payment_Allocation__c

The part of one payment applied to one installment, split into principal, interest and penalty. It connects payments
with the repayment schedule. The Front Office checks it to explain how a payment was applied.

## Design decisions

- **Person Accounts for individual borrowers.** Companies and individuals are both `Account` records, so one
  `Borrower__c` lookup serves both. Enabling Person Accounts cannot be undone.
- **Payment allocation is a junction object.** One payment can cover several installments and one installment can be
  paid by several payments. `Payment_Allocation__c` has a master-detail relationship to each side, which uses both of
  the two master-detail relationships a custom object can have.
- **Children that have no meaning alone use master-detail.** Parties, documents and credit reports belong to an
  application; installments and payments belong to a loan. Deleting the parent deletes them.
- **References between independent records use lookup.** Borrower, product, opportunity and case links do not make
  one record part of another.
- **One record page per object, separate highlights per borrower type.** Compact layouts are assigned by record
  type, so companies and individuals share a page but show different key fields.
- **A separate Path for each application record type.** A Path is defined per record type, so Business and Consumer
  applications each have their own.
- **Page layout assignment is a manual step.** It is stored in profiles, which this repository does not commit.
- **Totals are calculated by the platform.** Figures such as outstanding principal, unallocated amount and document counts are roll-up summary or formula fields, so users do not enter them by hand.
