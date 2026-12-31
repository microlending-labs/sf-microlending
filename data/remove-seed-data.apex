List<List<SObject>> steps = new List<List<SObject>>();
steps.add([SELECT Id FROM Case WHERE Subject LIKE '%(Demo)']);
steps.add([SELECT Id FROM Loan__c WHERE Borrower__r.Name LIKE '%(Demo)']);
steps.add([SELECT Id FROM Loan_Application__c WHERE Borrower__r.Name LIKE '%(Demo)']);
steps.add([SELECT Id FROM Opportunity WHERE Name LIKE '%(Demo)']);
steps.add([SELECT Id FROM Lead WHERE LastName LIKE '%(Demo)']);
steps.add([SELECT Id FROM Contact WHERE LastName LIKE '%(Demo)' AND IsPersonAccount = false]);
steps.add([SELECT Id FROM Account WHERE Name LIKE '%(Demo)']);
steps.add([SELECT Id FROM Loan_Product__c WHERE Product_Code__c LIKE 'DEMO-%']);
for (List<SObject> records : steps) {
    if (records.isEmpty()) continue;
    delete records;
    Database.emptyRecycleBin(records);
}