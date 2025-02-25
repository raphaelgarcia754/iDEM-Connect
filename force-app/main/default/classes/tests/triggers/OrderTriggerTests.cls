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

  @isTest
  public static void testPositiveSingleRecordBeforeDeleteRelatedOrders() {
    // GIVEN
    // Test data setup
    User usr = TestDataFactory.createStandardUser();
    TestDataFactory.createAccountsWithOrdersAndProducts(1, 10, 5);
    assertNumberCreatedRecords(1, 10, 5);
    List<Order> ordsToDelete = TestDataFactory.selectOneOrderPerAccount();
    assertNumberOrdersToDelete(ordsToDelete, 1);

    // WHEN
    testRunDeleteTrigger(usr, ordsToDelete);

    // THEN
    // Verify that the Active Status of the related Account has the value true.
    assertRelatedAccountActiveStatus(true, 1, 1);
    // Verify that the Order has been deleted.
    assertOrderDeleted(ordsToDelete);
  }

  @isTest
  public static void testPositiveMultipleRecordsBeforeDeleteRelatedOrders() {
    // GIVEN
    // Test data setup
    User usr = TestDataFactory.createStandardUser();
    TestDataFactory.createAccountsWithOrdersAndProducts(20, 10, 5);
    assertNumberCreatedRecords(20, 10, 5);
    List<Order> ordsToDelete = TestDataFactory.selectOneOrderPerAccount();
    assertNumberOrdersToDelete(ordsToDelete, 20);

    // WHEN
    testRunDeleteTrigger(usr, ordsToDelete);

    // THEN
    // Verify that the Active Status of each related Account has the value true.
    assertRelatedAccountActiveStatus(true, 1, 20);
    // Verify that the Orders have been deleted.
    assertOrderDeleted(ordsToDelete);
  }

  @isTest
  public static void testPositiveSingleRecordBeforeDeleteNoRelatedOrders() {
    // GIVEN
    // Test data setup
    User usr = TestDataFactory.createStandardUser();
    TestDataFactory.createAccountsWithOrdersAndProducts(1, 1, 5);
    assertNumberCreatedRecords(1, 1, 5);
    List<Order> ordsToDelete = TestDataFactory.selectOneOrderPerAccount();
    assertNumberOrdersToDelete(ordsToDelete, 1);

    // WHEN
    testRunDeleteTrigger(usr, ordsToDelete);

    // THEN
    // Verify that the Active Status of the related Account has the value false.
    assertRelatedAccountActiveStatus(false, 1, 1);
    // Verify that the Order has been deleted.
    assertOrderDeleted(ordsToDelete);
  }

  @isTest
  public static void testPositiveMultipleRecordsBeforeDeleteNoRelatedOrders() {
    // GIVEN
    // Test data setup
    User usr = TestDataFactory.createStandardUser();
    TestDataFactory.createAccountsWithOrdersAndProducts(20, 1, 5);
    assertNumberCreatedRecords(20, 1, 5);
    List<Order> ordsToDelete = TestDataFactory.selectOneOrderPerAccount();
    assertNumberOrdersToDelete(ordsToDelete, 20);

    // WHEN
    testRunDeleteTrigger(usr, ordsToDelete);

    // THEN
    // Verify that the Active Status of each related Account has the value false.
    assertRelatedAccountActiveStatus(false, 1, 20);
    // Verify that the Orders have been deleted.
    assertOrderDeleted(ordsToDelete);
  }

  @isTest
  public static void testPositiveMultipleRecordsBeforeDeleteSomeRelatedOrders() {
    // GIVEN
    // Test data setup
    User usr = TestDataFactory.createStandardUser();
    TestDataFactory.createAccountsWithOrdersAndProducts(20, 10, 5);
    assertNumberCreatedRecords(20, 10, 5);
    TestDataFactory.deleteAllOrdersButOneForAccounts(10);
    assertNumberAccountsWithOneOrder(10);
    List<Order> ordsToDelete = TestDataFactory.selectOneOrderPerAccount();
    assertNumberOrdersToDelete(ordsToDelete, 20);

    // WHEN
    testRunDeleteTrigger(usr, ordsToDelete);

    // THEN
    // Verify that the Active Status of the 10 first Accounts has the value false.
    assertRelatedAccountActiveStatus(false, 1, 10);
    // Verify that the Active Status of the 10 other Accounts has the value true.
    assertRelatedAccountActiveStatus(true, 11, 20);
    // Verify that the Orders have been deleted.
    assertOrderDeleted(ordsToDelete);
  }

  // TEST CLASS METHODS

  private static void assertNumberCreatedRecords(
    Integer numAccs,
    Integer numOrdsPerAcc,
    Integer numOrdItmsPerOrd
  ) {
    List<Account> accs = AccountSelector.get();
    List<Order> ords = OrderSelector.getAccountId();
    List<Order> ordsPerAcc = new List<Order>();
    List<OrderItem> ordItms = OrderItemSelector.getOrderId();
    List<OrderItem> ordItmsPerOrd = new List<OrderItem>();

    Assert.areEqual(
      numAccs,
      accs.size(),
      'Expected number of Accounts should be ' + numAccs + '.'
    );

    for (Integer i = 0; i < accs.size(); i++) {
      TestUtil.getListOrdersPerAccount(accs, ords, ordsPerAcc, i);
      Assert.areEqual(
        numOrdsPerAcc,
        ordsPerAcc.size(),
        'Expected number of Orders per Account should be ' + numOrdsPerAcc + '.'
      );
      for (Integer j = 0; j < ordsPerAcc.size(); j++) {
        TestUtil.getListOrderProductsPerOrder(
          ordsPerAcc,
          ordItms,
          ordItmsPerOrd,
          j
        );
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
    List<Account> accs = AccountSelector.get();
    List<Order> ords = OrderSelector.getAccountId();
    List<Order> ordsPerAcc = new List<Order>();
    List<OrderItem> ordItms = OrderItemSelector.getOrderId();
    List<OrderItem> ordItmsPerOrd = new List<OrderItem>();
    List<Order> ordsWithNoItms = new List<Order>();
    Integer i = 0;

    for (Integer j = 0; j < accs.size(); j++) {
      TestUtil.getListOrdersPerAccount(accs, ords, ordsPerAcc, j);
      for (Integer k = 0; k < ordsPerAcc.size(); k++) {
        TestUtil.getListOrderProductsPerOrder(
          ordsPerAcc,
          ordItms,
          ordItmsPerOrd,
          k
        );
        if (ordItmsPerOrd.size() == 0) {
          ordsWithNoItms.add(ordsPerAcc[k]);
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

  private static void assertNumberAccountsWithOneOrder(Integer numAccs) {
    List<Account> accs = AccountSelector.get();
    List<Order> ords = OrderSelector.getAccountId();
    List<Order> ordsPerAcc = new List<Order>();
    Integer i = 0;

    for (Integer j = 0; j < accs.size(); j++) {
      TestUtil.getListOrdersPerAccount(accs, ords, ordsPerAcc, j);
      if (ordsPerAcc.size() == 1) {
        i++;
      }
      ordsPerAcc.clear();
    }

    Assert.areEqual(
      numAccs,
      i,
      'The number of Accounts with one Order should be ' + numAccs + '.'
    );
  }

  private static void assertNumberOrdersToDelete(
    List<Order> ordsToDelete,
    Integer numOrdsToDelete
  ) {
    Assert.areEqual(
      numOrdsToDelete,
      ordsToDelete.size(),
      'The number of Orders to be deleted should be ' + numOrdsToDelete + '.'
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

  private static void testRunDeleteTrigger(User usr, List<Order> ordsToDelete) {
    System.runAs(usr) {
      String userId = UserInfo.getUserId();
      for (Order ordToDelete : ordsToDelete) {
        ordToDelete.OwnerId = userId;
      }
      update ordsToDelete;
      Test.startTest();
      delete ordsToDelete;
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
    List<Order> updatedOrds = OrderSelector.getStatus();

    for (Order updatedOrd : updatedOrds) {
      Assert.areEqual(
        status,
        updatedOrd.Status,
        'Expected status should be ' + status + '.'
      );
    }
  }

  private static void assertRelatedAccountActiveStatus(
    Boolean status,
    Integer firstAcc,
    Integer lastAcc
  ) {
    List<Account> relatedAccs = AccountSelector.getActive();

    for (Integer i = (firstAcc - 1); i < lastAcc; i++) {
      Account relatedAcc = relatedAccs[i];
      Assert.areEqual(
        status,
        relatedAcc.Active__c,
        'Expected value for the Active field of Account at the index ' +
          i +
          ' should be ' +
          status +
          '.'
      );
    }
  }

  private static void assertOrderDeleted(List<Order> ordsToDelete) {
    List<Order> deletedOrds = OrderSelector.getIdInOrderList(ordsToDelete);

    Assert.areEqual(
      0,
      deletedOrds.size(),
      'The Order(s) should have been deleted.'
    );
  }
}
