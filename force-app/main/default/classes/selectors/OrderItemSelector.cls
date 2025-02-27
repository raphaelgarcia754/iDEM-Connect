/**
 * This selector class contains methods with SOQL queries for Order Products.
 *
 */
public with sharing class OrderItemSelector {
  /**
   * This selector method contains an SOQL query to get Order Products related
   * Order Ids.
   * 
   * @return a list of Order Products
   *
   */
  public static List<OrderItem> getOrderId() {
    return [SELECT OrderId FROM OrderItem];
  }

  /**
   * This selector method contains an SOQL query to get Order Products related
   * Order Ids when they are in a list of Orders.
   *
   * @return a list of Order Products
   * @param listOrds the list of Orders
   *
   */
  public static List<OrderItem> getOrderIdInOrderList(List<Order> listOrds) {
    return [
      SELECT OrderId
      FROM OrderItem
      WHERE OrderId IN :listOrds
    ];
  }
}
