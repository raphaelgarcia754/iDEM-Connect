/**
 * This selector class contains methods with SOQL queries for Orders.
 *
 */
public with sharing class OrderSelector {
  public static List<Order> getAccountId() {
    return [SELECT AccountId FROM Order];
  }

  public static List<Order> getStatus() {
    return [SELECT Status FROM Order];
  }

  public static List<Order> getEffectiveDateStatus() {
    return [SELECT EffectiveDate, Status FROM Order];
  }

  public static List<Order> getAccountIdInAccountList(list<Account> listAccs) {
    return [SELECT AccountId FROM Order WHERE AccountId IN :listAccs];
  }

  public static List<Order> getIdInOrderList(List<Order> listOrds) {
    return [
      SELECT Id
      FROM Order
      WHERE Id IN :listOrds
    ];
  }
}
