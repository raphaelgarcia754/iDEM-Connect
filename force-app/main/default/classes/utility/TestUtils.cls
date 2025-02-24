public with sharing class TestUtils {
  public static void getListOrdersPerAccount(
    list<Account> accs,
    list<Order> ords,
    list<Order> ordsPerAcc,
    Integer i
  ) {
    for (Order ord : ords) {
      if (ord.AccountId == accs[i].id) {
        ordsPerAcc.add(ord);
      }
    }
  }

  public static void getListOrderItemsPerOrder(
    list<Order> ordsPerAcc,
    list<OrderItem> ordItms,
    list<OrderItem> ordItmsPerOrd,
    Integer i
  ) {
    for (OrderItem ordItm : ordItms) {
      if (ordItm.OrderId == ordsPerAcc[i].id) {
        ordItmsPerOrd.add(ordItm);
      }
    }
  }
}
