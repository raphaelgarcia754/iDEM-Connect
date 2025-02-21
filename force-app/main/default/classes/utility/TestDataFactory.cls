/**
 * This test utility class generates data for tests.
 *
 */
@isTest
public class TestDataFactory {
  public static User createStandardUser() {
    // Create a unique UserName.
    String uniqueUserName =
      'standarduser' +
      DateTime.now().getTime() +
      '@testorg.com';
    // This code runs as the system user.
    Profile pfl = [SELECT Id FROM Profile WHERE Name = 'Standard User'];
    User usr = new User(
      Alias = 'standt',
      Email = 'standarduser@testorg.com',
      EmailEncodingKey = 'UTF-8',
      LastName = 'Testing',
      LanguageLocaleKey = 'en_US',
      LocaleSidKey = 'fr_FR',
      ProfileId = pfl.Id,
      TimeZoneSidKey = 'Europe/Paris',
      UserName = uniqueUserName
    );
    return usr;
  }

  public static void createAccountsWithOrdersAndProducts(
    Integer numAccs,
    Integer numOrdsPerAcc,
    Integer numOrdItmsPerOrd
  ) {
    Product2 pdt = createProductData('Test Product');
    insert pdt;
    PricebookEntry pbe = createPricebookEntryData(pdt.id);
    insert pbe;
    List<Account> accs = new List<Account>();
    List<Order> ords = new List<Order>();
    List<OrderItem> ordItms = new List<OrderItem>();
    for (Integer i = 0; i < numAccs; i++) {
      Account acc = createAccountData('Test account ' + i);
      accs.add(acc);
    }
    insert accs;
    for (Account acc : accs) {
      for (Integer i = 0; i < numOrdsPerAcc; i++) {
        Order ord = createOrderData('Draft', acc.id);
        ords.add(ord);
      }
    }
    insert ords;
    for (Order ord : ords) {
      for (Integer i = 0; i < numOrdItmsPerOrd; i++) {
        OrderItem ordItm = createOrderProductData(pbe.id, ord.id);
        ordItms.add(ordItm);
      }
    }
    insert ordItms;
  }

  public static List<Order> activateOrder() {
    List<Order> ordsToActivate = [SELECT Status FROM Order];

    for (Order ordToActivate : ordsToActivate) {
      ordToActivate.Status = 'Activated';
    }
    return ordsToActivate;
  }

  public static List<Order> updateOrderStartDate() {
    List<Order> ordsToUpdate = [SELECT EffectiveDate, Status FROM Order];

    for (Order ordToUpdate : ordsToUpdate) {
      ordToUpdate.EffectiveDate = date.newInstance(2025, 2, 1);
    }
    return ordsToUpdate;
  }

  public static void deleteAllOrdersProductsForAccounts(Integer numAccs) {
    List<Account> accs = [
      SELECT Id
      FROM Account
      LIMIT :numAccs
    ];

    List<Order> ords = [SELECT AccountId FROM Order WHERE AccountId IN :accs];

    List<OrderItem> ordItms = [
      SELECT OrderId
      FROM OrderItem
      WHERE OrderId IN :ords
    ];

    delete ordItms;
  }

  public static Product2 createProductData(String productName) {
    // Create a Product.
    Product2 pdt = new Product2(Name = productName);
    return pdt;
  }

  public static PricebookEntry createPricebookEntryData(Id productId) {
    // Create a Pricebook Entry related to a Product.
    PricebookEntry pbe = new PricebookEntry(
      Pricebook2Id = Test.getStandardPricebookId(),
      Product2Id = productId,
      UnitPrice = 100,
      IsActive = true
    );
    return pbe;
  }

  public static Account createAccountData(String accountName) {
    Account acc = new Account(Name = accountName, Active__c = true);
    return acc;
  }

  public static Order createOrderData(String status, Id accountId) {
    Order ord = new Order(
      AccountId = accountId,
      Status = status,
      EffectiveDate = System.today(),
      Pricebook2Id = Test.getStandardPricebookId()
    );
    return ord;
  }

  public static OrderItem createOrderProductData(
    Id priceBookEntryId,
    Id orderId
  ) {
    OrderItem ordItm = new OrderItem(
      OrderId = orderId,
      PricebookEntryId = priceBookEntryId,
      Quantity = 1,
      UnitPrice = 100
    );
    return ordItm;
  }
}
