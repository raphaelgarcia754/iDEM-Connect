/**
 * This test class contains positive tests for the AddCallTaskToInactiveAccountsBatch class.
 *
 */
@isTest
private class AddCallTaskToInactiveAccountsBatchTests {
  @testSetup
  static void testSetup() {
    // Create 20 active Accounts with 1 related Call Task.
    TestDataFactory.createAccountsWithTask(20);
  }

  @isTest
  static void testBatchPositiveActiveAccountsCallTask() {
    // GIVEN
    User usr = TestDataFactory.createStandardUser();

    // WHEN
    testRunBatch(usr);

    // THEN
    // No new Call Task should have been inserted.
    assertNewCallTasks(0);
  }

  @isTest
  static void testBatchPositiveInactiveAccountsCallTask() {
    // GIVEN
    User usr = TestDataFactory.createStandardUser();
    TestDataFactory.deactivateAccounts(20);

    // WHEN
    testRunBatch(usr);

    // THEN
    // No new Call Task should have been inserted.
    assertNewCallTasks(0);
  }

  @isTest
  static void testBatchPositiveInactiveAccountsOtherTask() {
    // GIVEN
    User usr = TestDataFactory.createStandardUser();
    TestDataFactory.deactivateAccounts(20);
    TestDataFactory.updateTypeField(20);

    // WHEN
    testRunBatch(usr);

    // THEN
    // 20 new Call Tasks, each related to an Account, should have been inserted.
    assertNewCallTasks(20);
  }

  @isTest
  static void testBatchPositiveMultipleStatusesAccountsMultipleTypesTask() {
    // GIVEN
    User usr = TestDataFactory.createStandardUser();
    TestDataFactory.deactivateAccounts(10);
    TestDataFactory.updateTypeField(5);

    // WHEN
    testRunBatch(usr);

    // THEN
    // 5 new Call Tasks, each related to the first 5 Accounts, should have been inserted.
    assertNewCallTasks(5);
  }

  // TEST CLASS METHODS

  private static void testRunBatch(User usr) {
    try {
      Test.startTest();
      System.runAs(usr) {
        AddCallTaskToInactiveAccountsBatch callTskBatch = new AddCallTaskToInactiveAccountsBatch();
        Database.executeBatch(callTskBatch);
      }
      Test.stopTest();
    } catch (Exception e) {
      Assert.fail('Should not have thrown any exception.');
    }
  }

  private static void assertNewCallTasks(Integer newCallTsksSize) {
    List<Account> accs = AccountSelector.get();
    List<Task> newCallTsks = TaskSelector.getAllDataTypeCallSubjectNotTest();
    Assert.areEqual(
      newCallTsks.size(),
      newCallTsksSize,
      'Expected size for the list of the new call type Tasks should be ' +
      newCallTsksSize
    );

    for (Integer i = 0; i < newCallTsks.size(); i++) {
      Task newCallTsk = newCallTsks[i];
      Account acc = accs[i];
      Assert.areEqual(
        newCallTsk.WhatId,
        acc.Id,
        'Expected WhatId field value for the Task should be the Id field value of an Account.'
      );
      Assert.areEqual(
        'Call',
        newCallTsk.Type,
        'Expected Type field value for the Task should be Call.'
      );
      Assert.areEqual(
        'Call',
        newCallTsk.Subject,
        'Expected Subject field value for the Task should be Call.'
      );
      Assert.areEqual(
        'Not Started',
        newCallTsk.Status,
        'Expected Status field value for the Task should be Not Started.'
      );
      Assert.areEqual(
        'Normal',
        newCallTsk.Priority,
        'Expected Priority field valuefor the Task should be Call.'
      );
      Assert.areEqual(
        true,
        newCallTsk.IsReminderSet,
        'Expected IsReminderSet field value for the Task should be true.'
      );
      Assert.areEqual(
        DateTime.now().addDays(5).date(),
        newCallTsk.ReminderDateTime.date(),
        'Expected ReminderDateTime field value for the Task should be 5 days from today.'
      );
    }
  }
}
