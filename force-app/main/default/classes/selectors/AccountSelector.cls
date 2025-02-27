/**
 * This selector class contains methods with SOQL queries for Accounts.
 *
 */
public with sharing class AccountSelector {
  /**
   * This selector method contains an SOQL query to get Ids from Accounts.
   * 
   * @return a list of Accounts
   *
   */
  public static list<Account> get() {
    return [
      SELECT Id
      FROM Account
    ];
  }

  /**
   * This selector method contains an SOQL query to get a limited number of Ids
   * from Accounts according to numerical values passed as parameters.
   *
   * @return a list of Accounts
   * @param limitNum  the number of Account Ids to retrieve
   * @param offsetNum the number of the starting row in the result set returned
   *
   */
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

  /**
   * This selector method contains an SOQL query to get Ids from Accounts
   * related to Orders.
   *
   * @return a list of Accounts
   * 
   */
  public static list<Account> getOrderRelated() {
    return [
      SELECT Id
      FROM Account
      WHERE Id IN (SELECT AccountId FROM Order)
    ];
  }

  /**
   * This selector method contains an SOQL query to get the custom Active field
   * from Accounts.
   * 
   * @return a list of Accounts
   *
   */
  public static list<Account> getActive() {
    return [
      SELECT Active__c
      FROM Account
    ];
  }

  /**
   * This selector method contains an SOQL query to get the custom Active field
   * from Accounts related to Orders in a list.
   *
   * @return a list of Accounts
   * @param listOrds the list of Orders
   *
   */
  public static list<Account> getActiveIdInOrderList(List<Order> listOrds) {
    return [
      SELECT Active__c
      FROM Account
      WHERE Id IN (SELECT AccountId FROM Order WHERE Id IN :listOrds)
    ];
  }
}
