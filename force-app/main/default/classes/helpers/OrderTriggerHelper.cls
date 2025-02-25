public with sharing class OrderTriggerHelper {
  public OrderTriggerHelper() {
  }

  public void checkRelatedOrderProducts(
    List<Order> newOrds,
    Map<ID, Order> mapOldOrds
  ) {
    OrderService.addErrorMessageForActivatedOrdersNoOrderProduct(
      newOrds,
      mapOldOrds
    );
  }

  public void checkRelatedAccountRelatedOrders(List<Order> oldOrds) {
    AccountService.updateActiveFieldToFalseForAccountsWhenOneRelatedOrder(
      oldOrds
    );
  }
}
