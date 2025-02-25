public class AddCallTaskToInactiveAccountsBatch implements Database.Batchable<sObject> {
  public Database.QueryLocator start(
    Database.BatchableContext batchableContext
  ) {
    return Database.getQueryLocator(
      'SELECT Id FROM Account WHERE Active__c = FALSE'
    );
  }

  public void execute(
    Database.BatchableContext batchableContext,
    List<Account> scope
  ) {
    TaskService.insertCallTasksForInactiveAccounts(scope);
  }

  public void finish(Database.BatchableContext batchableContext) {
  }
}
