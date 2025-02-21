@isTest
public class OrderTriggerTests {
  @isTest
  public static void testPositiveSingleRecordBeforeUpdateNoRelatedOrderProducts() {
    // GIVEN
    // Test data setup
    User usr = TestDataFactory.createStandardUser();
    TestDataFactory.createAccountsWithOrdersAndProducts(1, 1, 0);
    assertNumberCreatedRecords(1, 1, 0);
    List<Order> ordsToUpdate = TestDataFactory.activateOrder();
    assertOrderStatusBeforeUpdate(ordsToUpdate, 'Activated');

    // WHEN
    Exception e = testRunUpdateTriggerException(usr, ordsToUpdate);

    // THEN
    // Verify that a DML Exception with the correct message has been thrown.
    assertErrorMessage(
      e,
      'Please add at least one Order Product to activate this Order.'
    );
    // Verify that the Status of the Order has the value "Draft".
    assertOrderStatusAfterUpdate('Draft');
  }

  @isTest
  public static void testPositiveSingleRecordBeforeUpdateNoRelatedOrderProductsNoActivation() {
    // GIVEN
    // Test data setup
    User usr = TestDataFactory.createStandardUser();
    TestDataFactory.createAccountsWithOrdersAndProducts(1, 1, 0);
    assertNumberCreatedRecords(1, 1, 0);
    List<Order> ordsToUpdate = TestDataFactory.updateOrderStartDate();
    assertOrderNewStartDate(ordsToUpdate, date.newInstance(2025, 2, 1));
    assertOrderStatusBeforeUpdate(ordsToUpdate, 'Draft');

    // WHEN
    Exception e = testRunUpdateTriggerNoException(usr, ordsToUpdate);

    // THEN
    // Verify that no exception has been thrown.
    Assert.IsNull(e, 'No exception should have been thrown.');
    // Verify that the Status of the Order still has the value "Draft".
    assertOrderStatusAfterUpdate('Draft');
  }

  @isTest
  public static void testPositiveMultipleRecordsBeforeUpdateNoRelatedOrderProducts() {
    // GIVEN
    // Test data setup
    User usr = TestDataFactory.createStandardUser();
    TestDataFactory.createAccountsWithOrdersAndProducts(20, 10, 0);
    assertNumberCreatedRecords(20, 10, 0);
    List<Order> ordsToUpdate = TestDataFactory.activateOrder();
    assertOrderStatusBeforeUpdate(ordsToUpdate, 'Activated');

    // WHEN
    Exception e = testRunUpdateTriggerException(usr, ordsToUpdate);

    // THEN
    // Verify that a DML Exception with the correct message has been thrown.
    assertErrorMessage(
      e,
      'Please add at least one Order Product to activate this Order.'
    );
    // Verify that the Status of each Order has the value "Draft".
    assertOrderStatusAfterUpdate('Draft');
  }

  @isTest
  public static void testPositiveMultipleRecordsBeforeUpdateNoRelatedOrderProductsNoActivation() {
    // GIVEN
    // Test data setup
    User usr = TestDataFactory.createStandardUser();
    TestDataFactory.createAccountsWithOrdersAndProducts(20, 10, 0);
    assertNumberCreatedRecords(20, 10, 0);
    List<Order> ordsToUpdate = TestDataFactory.updateOrderStartDate();
    assertOrderNewStartDate(ordsToUpdate, date.newInstance(2025, 2, 1));
    assertOrderStatusBeforeUpdate(ordsToUpdate, 'Draft');

    // WHEN
    Exception e = testRunUpdateTriggerNoException(usr, ordsToUpdate);

    // THEN
    // Verify that no exception has been thrown.
    Assert.IsNull(e, 'No exception should have been thrown.');
    // Verify that the Status each Order still has the value "Draft".
    assertOrderStatusAfterUpdate('Draft');
  }

  @isTest
  public static void testPositiveSingleRecordBeforeUpdateRelatedOrderProducts() {
    // GIVEN
    // Test data setup
    User usr = TestDataFactory.createStandardUser();
    TestDataFactory.createAccountsWithOrdersAndProducts(1, 1, 5);
    assertNumberCreatedRecords(1, 1, 5);
    List<Order> ordsToUpdate = TestDataFactory.activateOrder();
    assertOrderStatusBeforeUpdate(ordsToUpdate, 'Activated');

    // WHEN
    Exception e = testRunUpdateTriggerNoException(usr, ordsToUpdate);

    // THEN
    // Verify that no exception has been thrown.
    Assert.IsNull(e, 'No exception should have been thrown.');
    // Verify that the Status of the Order has the value "Activated".
    assertOrderStatusAfterUpdate('Activated');
  }

  @isTest
  public static void testPositiveMultipleRecordsBeforeUpdateRelatedOrderProducts() {
    // GIVEN
    // Test data setup
    User usr = TestDataFactory.createStandardUser();
    TestDataFactory.createAccountsWithOrdersAndProducts(20, 10, 5);
    assertNumberCreatedRecords(20, 10, 5);
    List<Order> ordsToUpdate = TestDataFactory.activateOrder();
    assertOrderStatusBeforeUpdate(ordsToUpdate, 'Activated');

    // WHEN
    Exception e = testRunUpdateTriggerNoException(usr, ordsToUpdate);

    // THEN
    // Verify that no exception has been thrown.
    Assert.IsNull(e, 'No exception should have been thrown.');
    // Verify that the Status of each Order has the value "Activated".
    assertOrderStatusAfterUpdate('Activated');
  }

  @isTest
  public static void testPositiveMultipleRecordsBeforeUpdateSomeRelatedOrderProducts() {
    // GIVEN
    // Test data setup
    User usr = TestDataFactory.createStandardUser();
    TestDataFactory.createAccountsWithOrdersAndProducts(20, 10, 5);
    assertNumberCreatedRecords(20, 10, 5);
    TestDataFactory.deleteAllOrdersProductsForAccounts(10);
    assertNumberAccountsWithNoOrderProducts(10);
    List<Order> ordsToUpdate = TestDataFactory.activateOrder();
    assertOrderStatusBeforeUpdate(ordsToUpdate, 'Activated');

    // WHEN
    Exception e = testRunUpdateTriggerException(usr, ordsToUpdate);

    // THEN
    // Verify that a DML Exception with the correct message has been thrown.
    assertErrorMessage(
      e,
      'Please add at least one Order Product to activate this Order.'
    );
    // Verify that the Status of each Order has the value "Draft".
    assertOrderStatusAfterUpdate('Draft');
  }

  // TEST CLASS METHODS

  private static void assertNumberCreatedRecords(
    Integer numAccs,
    Integer numOrdsPerAcc,
    Integer numOrdItmsPerOrd
  ) {
    List<Account> accs = [SELECT Id FROM Account];
    List<Order> ords = [SELECT AccountId FROM Order];
    List<OrderItem> ordItms = [SELECT OrderId FROM OrderItem];
    List<Order> ordsPerAcc = new List<Order>();
    List<OrderItem> ordItmsPerOrd = new List<OrderItem>();

    Assert.areEqual(
      numAccs,
      accs.size(),
      'Expected number of Accounts should be ' + numAccs + '.'
    );

    for (Account acc : accs) {
      for (Order ord : ords) {
        if (ord.AccountId == acc.id) {
          ordsPerAcc.add(ord);
        }
      }
      Assert.areEqual(
        numOrdsPerAcc,
        ordsPerAcc.size(),
        'Expected number of Orders per Account should be ' + numOrdsPerAcc + '.'
      );
      for (Order ordPerAcc : ordsPerAcc) {
        for (OrderItem ordItm : ordItms) {
          if (ordItm.OrderId == ordPerAcc.id) {
            ordItmsPerOrd.add(ordItm);
          }
        }
        Assert.areEqual(
          numOrdItmsPerOrd,
          ordItmsPerOrd.size(),
          'Expected number of Order Products per Order should be ' +
            numOrdItmsPerOrd +
            '.'
        );
        ordItmsPerOrd.clear();
      }
      ordsPerAcc.clear();
    }
  }

  private static void assertOrderStatusBeforeUpdate(
    List<Order> ordsToUpdate,
    String status
  ) {
    for (Order ordToUpdate : ordsToUpdate) {
      Assert.areEqual(
        status,
        ordToUpdate.Status,
        'Expected status should be ' + status + '.'
      );
    }
  }

  private static void assertOrderNewStartDate(
    List<Order> ordsToUpdate,
    Date newStartDate
  ) {
    for (Order ordToUpdate : ordsToUpdate) {
      Assert.areEqual(
        newStartDate,
        ordToUpdate.EffectiveDate,
        'Expected new Start Date should be ' + newStartDate + '.'
      );
    }
  }

  private static void assertNumberAccountsWithNoOrderProducts(Integer numAccs) {
    List<Account> accs = [SELECT Id FROM Account];
    List<Order> ords = [SELECT AccountId FROM Order];
    List<OrderItem> ordItms = [SELECT OrderId FROM OrderItem];
    List<Order> ordsPerAcc = new List<Order>();
    List<OrderItem> ordItmsPerOrd = new List<OrderItem>();
    List<Order> ordsWithNoItms = new List<Order>();
    Integer i = 0;

    for (Account acc : accs) {
      for (Order ord : ords) {
        if (ord.AccountId == acc.id) {
          ordsPerAcc.add(ord);
        }
      }
      for (Order ordPerAcc : ordsPerAcc) {
        for (OrderItem ordItm : ordItms) {
          if (ordItm.OrderId == ordPerAcc.id) {
            ordItmsPerOrd.add(ordItm);
          }
        }
        if (ordItmsPerOrd.size() == 0) {
          ordsWithNoItms.add(ordPerAcc);
        }
        ordItmsPerOrd.clear();
      }
      if (ordsWithNoItms.size() > 0) {
        i++;
      }
      ordsWithNoItms.clear();
      ordsPerAcc.clear();
    }
    Assert.areEqual(
      numAccs,
      i,
      'The number of Accounts with no Order Products should be ' + numAccs + '.'
    );
  }

  private static Exception testRunUpdateTriggerNoException(
    User usr,
    List<Order> ordsToUpdate
  ) {
    Exception e;
    try {
      testRunUpdateTrigger(usr, ordsToUpdate);
    } catch (Exception unexpectedE) {
      e = unexpectedE;
      Assert.fail('Should not have thrown any exception.');
    }
    return e;
  }

  private static Exception testRunUpdateTriggerException(
    User usr,
    List<Order> ordsToUpdate
  ) {
    Exception e;
    try {
      testRunUpdateTrigger(usr, ordsToUpdate);
      Assert.fail('An exception should have been thrown.');
    } catch (DmlException dmlE) {
      e = dmlE;
    }
    return e;
  }

  private static void testRunUpdateTrigger(User usr, List<Order> ordsToUpdate) {
    System.runAs(usr) {
      Test.startTest();
      update ordsToUpdate;
      Test.stopTest();
    }
  }

  private static void assertErrorMessage(Exception e, String message) {
    Assert.isTrue(
      e.getMessage().contains(message),
      'DML Exception message does not match : ' + e.getMessage() + '.'
    );
  }

  private static void assertOrderStatusAfterUpdate(String status) {
    List<Order> updatedOrds = [
      SELECT Status
      FROM Order
    ];

    for (Order updatedOrd : updatedOrds) {
      Assert.areEqual(
        status,
        updatedOrd.Status,
        'Expected status should be ' + status + '.'
      );
    }
  }
}
