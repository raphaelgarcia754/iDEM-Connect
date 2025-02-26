/**
 * This selector class contains methods with SOQL queries for Accounts.
 *
 */
public with sharing class AccountSelector {
  public static list<Account> get() {
    return [
      SELECT Id
      FROM Account
    ];
  }

  public static list<Account> getLimitedNumber(
    Integer limitNum,
    Integer offsetNum
  ) {
    return [
      SELECT Id
      FROM Account
      LIMIT :limitNum
      OFFSET :offsetNum
    ];
  }

  public static list<Account> getOrderRelated() {
    return [
      SELECT Id
      FROM Account
      WHERE Id IN (SELECT AccountId FROM Order)
    ];
  }

  public static list<Account> getActive() {
    return [
      SELECT Active__c
      FROM Account
    ];
  }

  public static list<Account> getActiveIdInOrderList(List<Order> listOrds) {
    return [
      SELECT Active__c
      FROM Account
      WHERE Id IN (SELECT AccountId FROM Order WHERE Id IN :listOrds)
    ];
  }
}
