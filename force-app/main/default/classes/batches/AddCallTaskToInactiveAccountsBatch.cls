/**
 * This batch only retrieves Accounts that have their Active field set to false, which means that
 * they don't have any related Order. Then, it calls a service method of the Task service class
 * that inserts a Call task for each Account from the list that doesn't already have a Call Task.
 *
 */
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
    TaskService.insertCallTaskForInactiveAccountsNoCallTask(scope);
  }

  public void finish(Database.BatchableContext batchableContext) {
  }
}
