public with sharing class OrderTriggerHelper {
  public OrderTriggerHelper() {
  }

  public void checkRelatedOrderProducts(
    List<Order> newOrds,
    Map<ID, Order> mapOldOrds
  ) {
    List<OrderItem> ordItms = [
      SELECT OrderId
      FROM OrderItem
      WHERE OrderId IN :newOrds
    ];

    Set<Id> setOrdItmsIds = new Set<Id>();
    for (OrderItem ordItm : ordItms) {
      setOrdItmsIds.add(ordItm.OrderId);
    }

    List<Order> newActivatedOrds = new List<Order>();

    for (Order newOrd : newOrds) {
      Order oldOrd = mapOldOrds.get(newOrd.Id);
      if (newOrd.Status == 'Activated' && oldOrd.Status == 'Draft') {
        newActivatedOrds.add(newOrd);
      }
    }

    for (Order newActivatedOrd : newActivatedOrds) {
      if (!setOrdItmsIds.contains(newActivatedOrd.id)) {
        newActivatedOrd.addError(
          'Please add at least one Order Product to activate this Order.'
        );
      }
    }
  }
}
