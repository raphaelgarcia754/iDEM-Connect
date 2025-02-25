public with sharing class AccountService {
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
