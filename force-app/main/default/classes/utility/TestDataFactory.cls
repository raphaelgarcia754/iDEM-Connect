/**
 * This test utility class generates data for tests.
 *
 */
@isTest
public class TestDataFactory {
  /**
   * This test utility method returns a Standard User with a unique UserName
   * to use with runAs methods.
   *
   * @return the user created
   *
   */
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

  /**
   * This test utility method inserts Accounts with related Orders per Account
   * and related Order Products per Order according to numerical values ​​passed as
   * parameters.
   *
   * @param  numAccts         the number of Accounts to be inserted
   * @param  numOrdsPerAcc    the number of Orders per Account to be inserted
   * @param  numOrdItmsPerOrd the number of Order Products per Account to be inserted
   *
   */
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

  /**
   * This test utility method inserts Accounts with one related Task
   * per Account according to a numerical value ​​passed as a parameter.
   *
   * @param  numAccs the number of Accounts to be inserted
   *
   */
  public static void createAccountsWithTask(Integer numAccs) {
    List<Account> accs = new List<Account>();
    List<Task> tsks = new List<Task>();
    for (Integer i = 0; i < numAccs; i++) {
      Account acc = createAccountData('Test account ' + i);
      accs.add(acc);
    }
    insert accs;
    for (Account acc : accs) {
      Task tsk = createTaskData(acc.id);
      tsks.add(tsk);
    }
    insert tsks;
  }

  /**
   * This test utility method returns a list of Orders whose Status has
   * been changed to "Activated".
   *
   * The list was first retrieved from the database.
   *
   * @return the list of Orders with the Status "Activated"
   *
   */
  public static List<Order> activateOrder() {
    List<Order> ordsToActivate = OrderSelector.getStatus();

    for (Order ordToActivate : ordsToActivate) {
      ordToActivate.Status = 'Activated';
    }
    return ordsToActivate;
  }

  /**
   * This test utility method returns a list of Orders whose Start Date
   * has been changed to 02/01/2025.
   *
   * The list was first retrieved from the database.
   *
   * @return the list of Orders with modified Start Date
   *
   */
  public static List<Order> updateOrderStartDate() {
    List<Order> ordsToUpdate = OrderSelector.getEffectiveDateStatus();

    for (Order ordToUpdate : ordsToUpdate) {
      ordToUpdate.EffectiveDate = date.newInstance(2025, 2, 1);
    }
    return ordsToUpdate;
  }

  /**
   * This test utility method deletes all Order Products related to a number of
   * Accounts according to numerical values ​​passed as parameters.
   *
   * The list was first retrieved from the database.
   *
   * @param numAccs the number of Accounts whose related Order Products must be deleted
   * @param offset  the starting row in the result set returned by a query
   *
   */
  public static void deleteAllOrdersProductsForAccounts(
    Integer numAccs,
    Integer offset
  ) {
    List<Account> accs = AccountSelector.getLimitedNumber(numAccs, offset);

    List<Order> ords = OrderSelector.getAccountIdInAccountList(accs);

    List<OrderItem> ordItms = OrderItemSelector.getOrderIdInOrderList(ords);

    delete ordItms;
  }

  /**
   * This test utility method returns a list of Orders consisting of the first
   * Order of each Account.
   *
   * @return the list of each Account's first Order
   *
   */
  public static List<Order> selectOneOrderPerAccount() {
    List<Order> ords = OrderSelector.getAccountId();

    List<Account> relatedAccs = AccountSelector.getOrderRelated();
    List<Order> ordsPerAcc = new List<Order>();
    List<Order> listOneOrdPerAcc = new List<Order>();

    for (Account relatedAcc : relatedAccs) {
      for (Order ord : ords) {
        if (ord.AccountId == relatedAcc.Id) {
          ordsPerAcc.add(ord);
        }
      }
      listOneOrdPerAcc.add(ordsPerAcc[0]);
      ordsPerAcc.clear();
    }
    return listOneOrdPerAcc;
  }

  /**
   * This test utility method deletes all Orders but one related to a number of
   * Accounts according to numerical values ​​passed as parameters.
   *
   * @param numAccs the number of Accounts whose related Order but one must be deleted
   * @param offset  the starting row in the result set returned by a query
   *
   */
  public static void deleteAllOrdersButOneForAccounts(
    Integer numAccs,
    Integer offset
  ) {
    List<Account> accs = AccountSelector.getLimitedNumber(numAccs, offset);

    List<Order> ords = OrderSelector.getAccountIdInAccountList(accs);
    List<Order> ordsPerAcc = new List<Order>();
    List<Order> ordsToDelete = new List<Order>();

    for (Integer i = 0; i < accs.size(); i++) {
      TestUtil.getListOrdersPerAccount(accs, ords, ordsPerAcc, i);
      for (Integer j = 1; j < ordsPerAcc.size(); j++) {
        ordsToDelete.add(ordsPerAcc[j]);
      }
      ordsPerAcc.clear();
    }

    delete ordsToDelete;
  }

  /**
   * This test utility method deactivate Accounts according to a numerical
   * value ​​passed as a parameter.
   *
   * @param numAccs the number of Accounts to be deactivated
   *
   */
  public static void deactivateAccounts(Integer numAccs) {
    List<Account> accs = AccountSelector.getActive();
    for (Integer i = 0; i < numAccs; i++) {
      accs[i].Active__c = false;
    }
    update accs;
  }

  /**
   * This test utility method updates the Type field of Tasks to 'Other' according
   * to a numerical value ​​passed as a parameter.
   *
   * @param numTsks the number of Tasks whose Type field must be updated
   *
   */
  public static void updateTypeField(Integer numTsks) {
    List<Task> tsks = TaskSelector.getType();
    for (Integer i = 0; i < numTsks; i++) {
      tsks[i].Type = 'Other';
    }
    update tsks;
  }

  /**
   * This test utility method returns a Product according to a String value for its
   * name ​​passed as a parameter.
   *
   * @return the created Product
   *
   */
  public static Product2 createProductData(String productName) {
    // Create a Product.
    Product2 pdt = new Product2(Name = productName);
    return pdt;
  }

  /**
   * This test utility method returns a Pricebook Entry according to an Id value for its
   * related Product ​​passed as a parameter.
   *
   * @return the created Pricebook Entry
   *
   */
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

  /**
   * This test utility method returns an Account according to a String value for its
   * name ​​passed as a parameter.
   *
   * @return the created Account
   *
   */
  public static Account createAccountData(String accountName) {
    Account acc = new Account(Name = accountName, Active__c = true);
    return acc;
  }

  /**
   * This test utility method returns an Order according to a String value for its
   * Status and an Id value for its related Account ​​passed as parameters.
   *
   * @return the created Order
   *
   */
  public static Order createOrderData(String status, Id accountId) {
    Order ord = new Order(
      AccountId = accountId,
      Status = status,
      EffectiveDate = System.today(),
      Pricebook2Id = Test.getStandardPricebookId()
    );
    return ord;
  }

  /**
   * This test utility method returns an Order Product according to an Id value for its
   * related Pricebook Entry and an Id value for its related Order ​​passed as parameters.
   *
   * @return the created Order Product
   *
   */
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

  /**
   * This test utility method returns a Task according to an Id value for its
   * related Account ​​passed as a parameter.
   *
   * @return the created Task
   *
   */
  public static Task createTaskData(Id accountId) {
    Task tsk = new Task(
      WhatId = accountId,
      Type = 'Call',
      Subject = 'TestCall',
      Status = 'Not Started',
      Priority = 'Normal',
      IsReminderSet = true,
      ReminderDateTime = DateTime.now().addDays(5)
    );
    return tsk;
  }
}
