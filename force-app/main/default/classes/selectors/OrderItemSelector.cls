/**
 * This selector class contains methods with SOQL queries for Order Products.
 *
 */
public with sharing class OrderItemSelector {
  public static List<OrderItem> getOrderId() {
    return [SELECT OrderId FROM OrderItem];
  }

  public static List<OrderItem> getOrderIdInOrderList(List<Order> listOrds) {
    return [
      SELECT OrderId
      FROM OrderItem
      WHERE OrderId IN :listOrds
    ];
  }
}
