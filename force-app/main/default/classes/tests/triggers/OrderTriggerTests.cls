/**
 * This test class contains positive tests for the Order trigger framework.
 *
 */
@isTest
public class OrderTriggerTests {
  /**
   * This test method verifies that a DML Exception with the correct Message has been
   * thrown by the trigger framework when one Order with no related Order Products is
   * updated from 'Draft' to 'Activated' in the database. It also verifies that no Order
   * Status has been updated.
   *
   */
  @isTest
  public static void testPositiveSingleRecordBeforeUpdateNoRelatedOrderProducts() {
    // GIVEN
    // Test data setup
    User usr = TestDataFactory.createStandardUser();
    TestDataFactory.createAccountsWithOrdersAndProducts(1, 1, 0);
    TestUtil.assertNumberCreatedRecords(1, 1, 0);
    List<Order> ordsToUpdate = TestDataFactory.activateOrder();
    TestUtil.assertOrderStatusBeforeUpdate(ordsToUpdate, 'Activated');

    // WHEN
    Exception e = TestUtil.testRunUpdateTriggerException(usr, ordsToUpdate);

    // THEN
    // Verify that a DML Exception with the correct Message has been thrown.
    TestUtil.assertErrorMessage(
      e,
      'Please add at least one Order Product to activate this Order.'
    );
    // Verify that the Status of the Order has the value "Draft".
    TestUtil.assertOrderStatusAfterUpdate('Draft');
  }

  /**
   * This test method verifies that no exception has been thrown by the trigger framework
   * when one Order with no related Order Products is updated in the database, but not from
   * 'Draft' to 'Activated'.
   *
   */
  @isTest
  public static void testPositiveSingleRecordBeforeUpdateNoRelatedOrderProductsNoActivation() {
    // GIVEN
    // Test data setup
    User usr = TestDataFactory.createStandardUser();
    TestDataFactory.createAccountsWithOrdersAndProducts(1, 1, 0);
    TestUtil.assertNumberCreatedRecords(1, 1, 0);
    List<Order> ordsToUpdate = TestDataFactory.updateOrderStartDate();
    TestUtil.assertOrderNewStartDate(
      ordsToUpdate,
      date.newInstance(2025, 2, 1)
    );
    TestUtil.assertOrderStatusBeforeUpdate(ordsToUpdate, 'Draft');

    // WHEN
    Exception e = TestUtil.testRunUpdateTriggerNoException(usr, ordsToUpdate);

    // THEN
    // Verify that no exception has been thrown.
    Assert.IsNull(e, 'No exception should have been thrown.');
    // Verify that the Status of the Order still has the value "Draft".
    TestUtil.assertOrderStatusAfterUpdate('Draft');
  }

  /**
   * This test method verifies that a DML Exception with the correct Message has been
   * thrown by the trigger framework when 200 Orders with no related Order Products are
   * updated from 'Draft' to 'Activated' in the database. It also verifies that no Order
   * Status has been updated.
   *
   */
  @isTest
  public static void testPositiveMultipleRecordsBeforeUpdateNoRelatedOrderProducts() {
    // GIVEN
    // Test data setup
    User usr = TestDataFactory.createStandardUser();
    TestDataFactory.createAccountsWithOrdersAndProducts(20, 10, 0);
    TestUtil.assertNumberCreatedRecords(20, 10, 0);
    List<Order> ordsToUpdate = TestDataFactory.activateOrder();
    TestUtil.assertOrderStatusBeforeUpdate(ordsToUpdate, 'Activated');

    // WHEN
    Exception e = TestUtil.testRunUpdateTriggerException(usr, ordsToUpdate);

    // THEN
    // Verify that a DML Exception with the correct Message has been thrown.
    TestUtil.assertErrorMessage(
      e,
      'Please add at least one Order Product to activate this Order.'
    );
    // Verify that the Status of each Order has the value "Draft".
    TestUtil.assertOrderStatusAfterUpdate('Draft');
  }

  /**
   * This test method verifies that no exception has been thrown by the trigger framework
   * when 200 Orders with no related Order Products are updated in the database, but not
   * from 'Draft' to 'Activated'.
   *
   */
  @isTest
  public static void testPositiveMultipleRecordsBeforeUpdateNoRelatedOrderProductsNoActivation() {
    // GIVEN
    // Test data setup
    User usr = TestDataFactory.createStandardUser();
    TestDataFactory.createAccountsWithOrdersAndProducts(20, 10, 0);
    TestUtil.assertNumberCreatedRecords(20, 10, 0);
    List<Order> ordsToUpdate = TestDataFactory.updateOrderStartDate();
    TestUtil.assertOrderNewStartDate(
      ordsToUpdate,
      date.newInstance(2025, 2, 1)
    );
    TestUtil.assertOrderStatusBeforeUpdate(ordsToUpdate, 'Draft');

    // WHEN
    Exception e = TestUtil.testRunUpdateTriggerNoException(usr, ordsToUpdate);

    // THEN
    // Verify that no exception has been thrown.
    Assert.IsNull(e, 'No exception should have been thrown.');
    // Verify that the Status each Order still has the value "Draft".
    TestUtil.assertOrderStatusAfterUpdate('Draft');
  }

  /**
   * This test method verifies that no exception has been thrown by the trigger framework
   * when one Order with 5 related Order Products is updated from 'Draft' to 'Activated'
   * in the database.
   *
   */
  @isTest
  public static void testPositiveSingleRecordBeforeUpdateRelatedOrderProducts() {
    // GIVEN
    // Test data setup
    User usr = TestDataFactory.createStandardUser();
    TestDataFactory.createAccountsWithOrdersAndProducts(1, 1, 5);
    TestUtil.assertNumberCreatedRecords(1, 1, 5);
    List<Order> ordsToUpdate = TestDataFactory.activateOrder();
    TestUtil.assertOrderStatusBeforeUpdate(ordsToUpdate, 'Activated');

    // WHEN
    Exception e = TestUtil.testRunUpdateTriggerNoException(usr, ordsToUpdate);

    // THEN
    // Verify that no exception has been thrown.
    Assert.IsNull(e, 'No exception should have been thrown.');
    // Verify that the Status of the Order has the value "Activated".
    TestUtil.assertOrderStatusAfterUpdate('Activated');
  }

  /**
   * This test method verifies that no exception has been thrown by the trigger framework
   * when 200 Orders with 5 related Order Products each are updated from 'Draft' to 'Activated'
   * in the database.
   *
   */
  @isTest
  public static void testPositiveMultipleRecordsBeforeUpdateRelatedOrderProducts() {
    // GIVEN
    // Test data setup
    User usr = TestDataFactory.createStandardUser();
    TestDataFactory.createAccountsWithOrdersAndProducts(20, 10, 5);
    TestUtil.assertNumberCreatedRecords(20, 10, 5);
    List<Order> ordsToUpdate = TestDataFactory.activateOrder();
    TestUtil.assertOrderStatusBeforeUpdate(ordsToUpdate, 'Activated');

    // WHEN
    Exception e = TestUtil.testRunUpdateTriggerNoException(usr, ordsToUpdate);

    // THEN
    // Verify that no exception has been thrown.
    Assert.IsNull(e, 'No exception should have been thrown.');
    // Verify that the Status of each Order has the value "Activated".
    TestUtil.assertOrderStatusAfterUpdate('Activated');
  }

  /**
   * This test method verifies that a DML Exception with the correct Message has been
   * thrown by the trigger framework when 100 Orders with no related Order Products and
   * 100 Orders with 5 related Order Products each are updated from 'Draft' to 'Activated'
   * in the database. It also verifies that no Order Status has been updated.
   *
   */
  @isTest
  public static void testPositiveMultipleRecordsBeforeUpdateSomeRelatedOrderProducts() {
    // GIVEN
    // Test data setup
    User usr = TestDataFactory.createStandardUser();
    TestDataFactory.createAccountsWithOrdersAndProducts(20, 10, 5);
    TestUtil.assertNumberCreatedRecords(20, 10, 5);
    TestDataFactory.deleteAllOrdersProductsForAccounts(10, 10);
    TestUtil.assertNumberAccountsWithNoOrderProducts(10);
    List<Order> ordsToUpdate = TestDataFactory.activateOrder();
    TestUtil.assertOrderStatusBeforeUpdate(ordsToUpdate, 'Activated');

    // WHEN
    Exception e = TestUtil.testRunUpdateTriggerException(usr, ordsToUpdate);

    // THEN
    // Verify that a DML Exception with the correct Message has been thrown.
    TestUtil.assertErrorMessage(
      e,
      'Please add at least one Order Product to activate this Order.'
    );
    // Verify that the Status of each Order has the value "Draft".
    TestUtil.assertOrderStatusAfterUpdate('Draft');
  }

  /**
   * This test method verifies that, when one Order is deleted, the trigger framework sets
   * the Active Status of the related Account to true when it has other related Orders.
   *
   */
  @isTest
  public static void testPositiveSingleRecordBeforeDeleteRelatedOrders() {
    // GIVEN
    // Test data setup
    User usr = TestDataFactory.createStandardUser();
    TestDataFactory.createAccountsWithOrdersAndProducts(1, 10, 5);
    TestUtil.assertNumberCreatedRecords(1, 10, 5);
    List<Order> ordsToDelete = TestDataFactory.selectOneOrderPerAccount();
    TestUtil.assertNumberOrdersToDelete(ordsToDelete, 1);

    // WHEN
    TestUtil.testRunDeleteTrigger(usr, ordsToDelete);

    // THEN
    // Verify that the Active Status of the related Account has the value true.
    TestUtil.assertRelatedAccountActiveStatus(true, 1, 1);
    // Verify that the Order has been deleted.
    TestUtil.assertOrderDeleted(ordsToDelete);
  }

  /**
   * This test method verifies that, when 20 Orders are deleted (1 per Account), the trigger
   * framework sets the Active Status of each related Account to true when they have other
   * related Orders.
   *
   */
  @isTest
  public static void testPositiveMultipleRecordsBeforeDeleteRelatedOrders() {
    // GIVEN
    // Test data setup
    User usr = TestDataFactory.createStandardUser();
    TestDataFactory.createAccountsWithOrdersAndProducts(20, 10, 5);
    TestUtil.assertNumberCreatedRecords(20, 10, 5);
    List<Order> ordsToDelete = TestDataFactory.selectOneOrderPerAccount();
    TestUtil.assertNumberOrdersToDelete(ordsToDelete, 20);

    // WHEN
    TestUtil.testRunDeleteTrigger(usr, ordsToDelete);

    // THEN
    // Verify that the Active Status of each related Account has the value true.
    TestUtil.assertRelatedAccountActiveStatus(true, 1, 20);
    // Verify that the Orders have been deleted.
    TestUtil.assertOrderDeleted(ordsToDelete);
  }

  /**
   * This test method verifies that, when one Order is deleted, the trigger framework sets
   * the Active Status of the related Account to false when it has no other related Orders.
   *
   */
  @isTest
  public static void testPositiveSingleRecordBeforeDeleteNoRelatedOrders() {
    // GIVEN
    // Test data setup
    User usr = TestDataFactory.createStandardUser();
    TestDataFactory.createAccountsWithOrdersAndProducts(1, 1, 5);
    TestUtil.assertNumberCreatedRecords(1, 1, 5);
    List<Order> ordsToDelete = TestDataFactory.selectOneOrderPerAccount();
    TestUtil.assertNumberOrdersToDelete(ordsToDelete, 1);

    // WHEN
    TestUtil.testRunDeleteTrigger(usr, ordsToDelete);

    // THEN
    // Verify that the Active Status of the related Account has the value false.
    TestUtil.assertRelatedAccountActiveStatus(false, 1, 1);
    // Verify that the Order has been deleted.
    TestUtil.assertOrderDeleted(ordsToDelete);
  }

  /**
   * This test method verifies that, when 20 Orders are deleted (1 per Account), the
   * trigger framework sets the Active Status of each related Account to false when they
   * have no other related Orders.
   *
   */
  @isTest
  public static void testPositiveMultipleRecordsBeforeDeleteNoRelatedOrders() {
    // GIVEN
    // Test data setup
    User usr = TestDataFactory.createStandardUser();
    TestDataFactory.createAccountsWithOrdersAndProducts(20, 1, 5);
    TestUtil.assertNumberCreatedRecords(20, 1, 5);
    List<Order> ordsToDelete = TestDataFactory.selectOneOrderPerAccount();
    TestUtil.assertNumberOrdersToDelete(ordsToDelete, 20);

    // WHEN
    TestUtil.testRunDeleteTrigger(usr, ordsToDelete);

    // THEN
    // Verify that the Active Status of each related Account has the value false.
    TestUtil.assertRelatedAccountActiveStatus(false, 1, 20);
    // Verify that the Orders have been deleted.
    TestUtil.assertOrderDeleted(ordsToDelete);
  }

  /**
   * This test method verifies that, when 20 Orders are deleted (1 per Account), the
   * trigger framework sets the Active Status of each related Account to false when they
   * have no other related Orders and to true when they have other related Orders.
   *
   */
  @isTest
  public static void testPositiveMultipleRecordsBeforeDeleteSomeRelatedOrders() {
    // GIVEN
    // Test data setup
    User usr = TestDataFactory.createStandardUser();
    TestDataFactory.createAccountsWithOrdersAndProducts(20, 10, 5);
    TestUtil.assertNumberCreatedRecords(20, 10, 5);
    TestDataFactory.deleteAllOrdersButOneForAccounts(10, 0);
    TestUtil.assertNumberAccountsWithOneOrder(10);
    List<Order> ordsToDelete = TestDataFactory.selectOneOrderPerAccount();
    TestUtil.assertNumberOrdersToDelete(ordsToDelete, 20);

    // WHEN
    TestUtil.testRunDeleteTrigger(usr, ordsToDelete);

    // THEN
    // Verify that the Active Status of the 10 first Accounts has the value false.
    TestUtil.assertRelatedAccountActiveStatus(false, 1, 10);
    // Verify that the Active Status of the 10 other Accounts has the value true.
    TestUtil.assertRelatedAccountActiveStatus(true, 11, 20);
    // Verify that the Orders have been deleted.
    TestUtil.assertOrderDeleted(ordsToDelete);
  }
}
