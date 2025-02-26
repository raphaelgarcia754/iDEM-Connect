/**
 * This service class contains a method for Orders.
 *
 */
public with sharing class OrderService {
  /**
   * This service class adds an Error Message when an Order with no Order Products is
   * activated.
   *
   * @param newOrds    the list of the new versions of the Orders in the trigger context
   * @param mapOldOrds the map of IDs to the old versions of the Orders in the trigger context
   *
   */
  public static void addErrorMessageForActivatedOrderNoOrderProduct(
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
}
