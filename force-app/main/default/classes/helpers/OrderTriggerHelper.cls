/**
 * This helper class contains a constructor and methods called by the Order trigger handler
 * to call methods from service classes.
 *
 */
public with sharing class OrderTriggerHelper {
  /**
   * This helper class constructor allows the Order trigger handler to instanciate the helper.
   *
   */
  public OrderTriggerHelper() {
  }

  /**
   * This handler class method is called by the Order trigger handler and calls the right method from the
   * Order service class.
   *
   * @param newOrds    the list of the new versions of the Orders in the trigger context
   * @param mapOldOrds the map of IDs to the old versions of the Orders in the trigger context
   *
   */
  public void checkRelatedOrderProducts(
    List<Order> newOrds,
    Map<ID, Order> mapOldOrds
  ) {
    OrderService.addErrorMessageForActivatedOrderNoOrderProduct(
      newOrds,
      mapOldOrds
    );
  }

  /**
   * This handler class method is called by the Order trigger handler and calls the right method from the
   * Account service class.
   *
   * @param oldOrds the list of the old versions of the Orders in the trigger context
   *
   */
  public void checkRelatedAccountRelatedOrders(List<Order> oldOrds) {
    AccountService.updateActiveFieldToFalseForAccountsWhenOneRelatedOrder(
      oldOrds
    );
  }
}
