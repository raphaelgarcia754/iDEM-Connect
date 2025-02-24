public with sharing class OrderTriggerHelper {
  public OrderTriggerHelper() {
  }

  public void checkRelatedOrderProducts(
    List<Order> newOrds,
    Map<ID, Order> mapOldOrds
  ) {
    List<OrderItem> ordItms = OrderItemSelector.getOrderIdInOrderList(newOrds);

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

  public void checkRelatedAccountRelatedOrders(List<Order> oldOrds) {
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
    update relatedAccs;
  }
}
