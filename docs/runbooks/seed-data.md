# Seed data: load, verify, remove (#19)

## Prerequisites
- Windows PowerShell 5.1 and Salesforce CLI (`sf`). Run all commands from the repository root.
- Person Accounts is enabled (see `org-preparation.md`) and the project metadata is deployed.
- The org has no project data.
- The System Administrator profile has these record types: Business Borrower, Individual Borrower, Consumer,
  Business, Loan Deal, Loan Servicing.
- The permission sets are assigned:
  ```powershell
  sf org assign permset -n Lending_Console_User -n Borrower_Data_Model_Access -n Loan_Pipeline_Access -n Loan_Product_Admin -n Loan_Application_Admin -n Application_Documents_Access -n Loan_Schedule_Access -n Payments_Access -n Loan_Servicing_Access -n Credit_Report_Raw_Response_Access -o <alias>
  ```

## Load
```powershell
powershell -ExecutionPolicy Bypass -File data\load-seed-data.ps1 -Org <alias>
```
Expected result: `Loaded records: 230`. Do not run it twice: the records would be duplicated.

## Record counts
| Object | Records |
|---|---|
| Loan_Product__c | 6 |
| Account (8 business, 8 person accounts) | 16 |
| Contact (15 business contacts, 8 person contacts) | 23 |
| Lead | 6 |
| Opportunity | 4 |
| Loan_Application__c | 12 |
| Application_Party__c | 12 |
| Required_Document__c | 24 |
| Credit_Report__c | 4 |
| Loan__c | 6 |
| Installment__c | 72 |
| Payment__c | 25 |
| Payment_Allocation__c | 25 |
| Case | 3 |

The load reports 230 records. The 8 person contacts are created by Salesforce and are not counted there.

## Verify
1. Count the records and compare them with the table above:
   ```powershell
   "Loan_Product__c","Account","Contact","Lead","Opportunity","Loan_Application__c","Application_Party__c","Required_Document__c","Credit_Report__c","Loan__c","Installment__c","Payment__c","Payment_Allocation__c","Case" | ForEach-Object { $n = (sf data query -q "SELECT Id FROM $_" -o <alias> --json | ConvertFrom-Json).result.totalSize; "$_ : $n" }
   ```
2. Check the borrower record types (expected: 8 and 8):
   ```powershell
   sf data query -q "SELECT RecordType.DeveloperName, IsPersonAccount, COUNT(Id) FROM Account GROUP BY RecordType.DeveloperName, IsPersonAccount" -o <alias>
   ```
3. Check the loans:
   ```powershell
   sf data query -q "SELECT Name, Status__c, Principal__c, Scheduled_Principal__c, Outstanding_Principal__c, Days_Past_Due__c FROM Loan__c" -o <alias>
   ```
   Scheduled Principal equals Principal. Active loans have 0 days past due, overdue loans more than 0,
   the closed loan has 0 outstanding principal.

## Dates
`data/export-date.txt` holds the export date. The load script moves every date forward by the number of days
between that date and today.

## Failed load
The load stops at the first failing file. Records loaded before it stay in the org. Files are loaded in this order:
Account, Loan_Product, Contact, Lead, Opportunity, Loan_Application, Application_Party, Required_Document,
Credit_Report, Loan, Installment, Payment, Payment_Allocation, Case.

Example: if a payment has Amount 0, everything up to Installment stays; there are no payments, allocations or cases.

To recover, run the command under "Remove the data", fix the cause and load again.

## Remove the data
This also deletes any other records that match the `(Demo)` / `DEMO-` markers.
```powershell
sf apex run --file data\remove-seed-data.apex -o <alias>
```
Run the count command from "Verify": every object shows 0 in an org that had no other records.