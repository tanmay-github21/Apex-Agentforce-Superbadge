global class FailBatch implements Database.Batchable<sObject>, Database.RaisesPlatformEvents {
    global Database.QueryLocator start(Database.BatchableContext bc) {
        return Database.getQueryLocator([SELECT Id FROM Account LIMIT 10]);
    }
    
    global void execute(Database.BatchableContext bc, List<Account> scope) {
        // Make it fail
        Integer x = 1 / 0;
    }

    global void finish(Database.BatchableContext bc) {
        System.debug('Finishing batch');
    }
}