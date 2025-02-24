public with sharing class OrderTriggerHandler {
  private boolean triggerIsExecuting;
  private integer triggerSize;
  public OrderTriggerHelper helper;

  public OrderTriggerHandler(boolean triggerIsExecuting, integer triggerSize) {
    this.triggerIsExecuting = triggerIsExecuting;
    this.triggerSize = triggerSize;
    this.helper = new OrderTriggerHelper();
  }

  public void beforeUpdate(List<Order> newOrds, Map<ID, Order> mapOldOrds) {
    helper.checkRelatedOrderProducts(newOrds, mapOldOrds);
  }
  public void beforeDelete(List<Order> oldOrds) {
    helper.checkRelatedAccountRelatedOrders(oldOrds);
  }
}
