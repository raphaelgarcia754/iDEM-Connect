/**
 * This test class contains positive tests for the batch.
 *
 */
@isTest
private class AddCallTaskToInactiveAccountsBatchTests {
  /**
   * This test setup method creates Accounts and Tasks for each test.
   *
   */
  @testSetup
  static void testSetup() {
    // Create 20 active Accounts with 1 related Call Task.
    TestDataFactory.createAccountsWithTask(20);
  }

  /**
   * This test method verifies that no new Call Task has been inserted for
   * Active Accounts that already have a Call task.
   *
   */
  @isTest
  static void testBatchPositiveActiveAccountsCallTask() {
    // GIVEN
    User usr = TestDataFactory.createStandardUser();

    // WHEN
    TestUtil.testRunBatch(usr);

    // THEN
    // No new Call Task should have been inserted.
    TestUtil.assertNewCallTasks(0);
  }

  /**
   * This test method verifies that no new Call Task has been inserted for
   * inactive Accounts that already have a Call task.
   *
   */
  @isTest
  static void testBatchPositiveInactiveAccountsCallTask() {
    // GIVEN
    User usr = TestDataFactory.createStandardUser();
    TestDataFactory.deactivateAccounts(20);

    // WHEN
    TestUtil.testRunBatch(usr);

    // THEN
    // No new Call Task should have been inserted.
    TestUtil.assertNewCallTasks(0);
  }

  /**
   * This test method verifies that new Call Tasks have been inserted for
   * inactive Accounts that don't have a Call task.
   *
   */
  @isTest
  static void testBatchPositiveInactiveAccountsOtherTask() {
    // GIVEN
    User usr = TestDataFactory.createStandardUser();
    TestDataFactory.deactivateAccounts(20);
    TestDataFactory.updateTypeField(20);

    // WHEN
    TestUtil.testRunBatch(usr);

    // THEN
    // 20 new Call Tasks, each related to an Account, should have been inserted.
    TestUtil.assertNewCallTasks(20);
  }

  /**
   * This test method verifies that new Call Tasks have been inserted only for
   * inactive Accounts that don't have a Call task but not for the others.
   *
   */
  @isTest
  static void testBatchPositiveMultipleStatusesAccountsMultipleTypesTask() {
    // GIVEN
    User usr = TestDataFactory.createStandardUser();
    TestDataFactory.deactivateAccounts(10);
    TestDataFactory.updateTypeField(5);

    // WHEN
    TestUtil.testRunBatch(usr);

    // THEN
    // 5 new Call Tasks, each related to the first 5 Accounts, should have been inserted.
    TestUtil.assertNewCallTasks(5);
  }
}
