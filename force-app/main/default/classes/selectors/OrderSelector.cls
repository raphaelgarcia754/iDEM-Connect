/**
 * This selector class contains methods with SOQL queries for Orders.
 *
 */
public with sharing class OrderSelector {
  /**
   * This selector method contains an SOQL query to get Order related Account Ids.
   *
   * @return a list of Orders
   * 
   */
  public static List<Order> getAccountId() {
    return [SELECT AccountId FROM Order];
  }

  /**
   * This selector method contains an SOQL query to the Status field from Orders.
   *
   * @return a list of Orders
   * 
   */
  public static List<Order> getStatus() {
    return [SELECT Status FROM Order];
  }

  /**
   * This selector method contains an SOQL query to the Start Date and Status fields
   * from Orders.
   *
   * @return a list of Orders
   * 
   */
  public static List<Order> getEffectiveDateStatus() {
    return [SELECT EffectiveDate, Status FROM Order];
  }

  /**
   * This selector method contains an SOQL query to get Order related Account
   * Ids when they are in a list of Accounts.
   *
   * @return a list of Orders
   * @param listAccs the list of Accounts
   *
   */
  public static List<Order> getAccountIdInAccountList(list<Account> listAccs) {
    return [SELECT AccountId FROM Order WHERE AccountId IN :listAccs];
  }

  /**
   * This selector method contains an SOQL query to get Order Ids when they are
   * in a list of Orders.
   *
   * @return a list of Orders
   * @param listOrds the list of Orders
   *
   */
  public static List<Order> getIdInOrderList(List<Order> listOrds) {
    return [
      SELECT Id
      FROM Order
      WHERE Id IN :listOrds
    ];
  }
}
