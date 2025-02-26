/**
 * This service class contains a method for Accounts.
 *
 */
public with sharing class AccountService {
  /**
   * This service class updates the Active field to the value false for Accounts with
   * only one related Order.
   * It runs in an Unit of Work.
   *
   * @param oldOrds the list of the old versions of the Orders in the trigger context
   *
   */
  public static void updateActiveFieldToFalseForAccountsWhenOneRelatedOrder(
    List<Order> oldOrds
  ) {
    fflib_SObjectUnitOfWork uow = new fflib_SObjectUnitOfWork(
      new List<Schema.SObjectType>{ Account.SObjectType }
    );

    List<Account> relatedAccs = AccountSelector.getActiveIdInOrderList(oldOrds);

    List<Order> relatedAccRelatedOrds = OrderSelector.getAccountIdInAccountList(
      relatedAccs
    );

    for (Account relatedAcc : relatedAccs) {
      Integer i = 0;
      for (Order relatedAccRelatedOrd : relatedAccRelatedOrds) {
        if (relatedAcc.Id == relatedAccRelatedOrd.AccountId) {
          i++;
        }
      }
      if (i == 1) {
        if (relatedAcc.Active__c == true) {
          relatedAcc.Active__c = false;
        }
      }
    }
    uow.registerDirty(relatedAccs);
    uow.commitWork();
  }
}
