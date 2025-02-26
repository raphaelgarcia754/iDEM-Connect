/**
 * This handler class contains a constructor and methods called by the Order trigger to
 * call methods from the helper.
 *
 */
public with sharing class OrderTriggerHandler {
  private boolean triggerIsExecuting;
  private integer triggerSize;
  public OrderTriggerHelper helper;

  /**
   * This handler class constructor allows the Order trigger to instanciate the handler.
   *
   * @param triggerIsExecuting  the trigger context variable that returns true when the trigger is executed
   * @param triggerSize         the total number of records in the trigger invocation
   *
   */
  public OrderTriggerHandler(boolean triggerIsExecuting, integer triggerSize) {
    this.triggerIsExecuting = triggerIsExecuting;
    this.triggerSize = triggerSize;
    this.helper = new OrderTriggerHelper();
  }

  /**
   * This handler class method is called by the Order trigger when the operation type is before
   * update and calls the right method from the helper.
   *
   * @param newOrds    the list of the new versions of the Orders in the trigger context
   * @param mapOldOrds the map of IDs to the old versions of the Orders in the trigger context
   *
   */
  public void beforeUpdate(List<Order> newOrds, Map<ID, Order> mapOldOrds) {
    helper.checkRelatedOrderProducts(newOrds, mapOldOrds);
  }

  /**
   * This handler class method is called by the Order trigger when the operation type is before
   * delete and calls the right method from the helper.
   *
   * @param oldOrds the list of the old versions of the Orders in the trigger context
   *
   */
  public void beforeDelete(List<Order> oldOrds) {
    helper.checkRelatedAccountRelatedOrders(oldOrds);
  }
}
