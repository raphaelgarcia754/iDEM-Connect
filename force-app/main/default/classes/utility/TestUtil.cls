/**
 * This test utility class contains test utility methods.
 */
public with sharing class TestUtil {
  /**
   * This test utility method associates Orders with Accounts.
   *
   * @param accs       the list of Accounts
   * @param ords       the list of Orders
   * @param ordsPerAcc the list of Orders per Account
   *
   */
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

  /**
   * This test utility method associates Order Products with Orders.
   *
   * @param ordsPerAcc    the list of Orders per Account
   * @param ordItms       the list of Order Products
   * @param ordItmsPerOrd the list of Order Products per Order
   *
   */
  public static void getListOrderProductsPerOrder(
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

  /**
   * This test utility method asserts that the number of records created for each Object is correct.
   *
   * @param numAccs          the number of Accounts created
   * @param numOrdsPerAcc    the number of Orders created per Account
   * @param numOrdItmsPerOrd the number of Order Products created per Order
   *
   */
  public static void assertNumberCreatedRecords(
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

  /**
   * This test utility method asserts that the value of the Status of each Order from a list is
   * correct.
   *
   * @param ordsToUpdate the list of Orders to be updated
   * @param status       the value of the Status
   *
   */
  public static void assertOrderStatusBeforeUpdate(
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

  /**
   * This test utility method asserts that the value of the new Start Date of each Order from
   * a list is correct.
   *
   * @param ordsToUpdate the list of Orders to be updated
   * @param status       the value of the new Start Date
   *
   */
  public static void assertOrderNewStartDate(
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

  /**
   * This test utility method asserts that the number of Accounts with no Order Products is
   * correct.
   *
   * @param numAccs the number of Accounts with no Order Products
   *
   */
  public static void assertNumberAccountsWithNoOrderProducts(Integer numAccs) {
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

  /**
   * This test utility method asserts that the number of Accounts with one Order is correct.
   *
   * @param numAccs the number of Accounts with one Order
   *
   */
  public static void assertNumberAccountsWithOneOrder(Integer numAccs) {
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

  /**
   * This test utility method asserts that the number of Orders to delete is correct.
   *
   * @param ordsToDelete    the list of Orders to delete
   * @param numOrdsToDelete the number of Orders to delete
   *
   */
  public static void assertNumberOrdersToDelete(
    List<Order> ordsToDelete,
    Integer numOrdsToDelete
  ) {
    Assert.areEqual(
      numOrdsToDelete,
      ordsToDelete.size(),
      'The number of Orders to be deleted should be ' + numOrdsToDelete + '.'
    );
  }

  /**
   * This test utility method returns an unexpected Exception if the Order trigger framework throws
   * an error when a list of Orders is updated.
   *
   * @return             the unexpected caught Exception
   * @param usr          the User created for the test
   * @param ordsToUpdate the list of Orders to update
   *
   */
  public static Exception testRunUpdateTriggerNoException(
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

  /**
   * This test utility method returns an expected DML Exception when the Order trigger framework throws
   * an error when a list of Orders is updated.
   *
   * @return             the expected caught DML Exception
   * @param usr          the User created for the test
   * @param ordsToUpdate the list of Orders to update
   *
   */
  public static Exception testRunUpdateTriggerException(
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

  /**
   * This test utility method runs a test as a test User by updating a list of Orders.
   *
   * @param usr          the User created for the test
   * @param ordsToUpdate the list of Orders to update
   *
   */
  public static void testRunUpdateTrigger(User usr, List<Order> ordsToUpdate) {
    System.runAs(usr) {
      Test.startTest();
      update ordsToUpdate;
      Test.stopTest();
    }
  }

  /**
   * This test utility method runs a test as a test User by making him the owner of the Orders from
   * the list and then deleting them.
   *
   * @param usr          the User created for the test
   * @param ordsToUpdate the list of Orders to delete
   *
   */
  public static void testRunDeleteTrigger(User usr, List<Order> ordsToDelete) {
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

  /**
   * This test utility method asserts that the Message from the DML Exception is correct.
   *
   * @param e       the DML Exception
   * @param message the Message
   *
   */
  public static void assertErrorMessage(Exception e, String message) {
    Assert.isTrue(
      e.getMessage().contains(message),
      'DML Exception message does not match : ' + e.getMessage() + '.'
    );
  }

  /**
   * This test utility method asserts that the value of the Status of each Order from a list
   * is correct.
   *
   * @param status the value of the Status
   *
   */
  public static void assertOrderStatusAfterUpdate(String status) {
    List<Order> updatedOrds = OrderSelector.getStatus();

    for (Order updatedOrd : updatedOrds) {
      Assert.areEqual(
        status,
        updatedOrd.Status,
        'Expected status should be ' + status + '.'
      );
    }
  }

  /**
   * This test utility method asserts that the value of the Active status of each specified Account
   * from a list is correct.
   *
   * @param status   the value of the Active status
   * @param firstAcc the first specified Account from a list
   * @param lastAcc  the last specified Account from a list
   *
   */
  public static void assertRelatedAccountActiveStatus(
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

  /**
   * This test utility method asserts that each Order from a list is deleted.
   *
   * @param ordsToDelete the list of Orders to delete
   */
  public static void assertOrderDeleted(List<Order> ordsToDelete) {
    List<Order> deletedOrds = OrderSelector.getIdInOrderList(ordsToDelete);

    Assert.areEqual(
      0,
      deletedOrds.size(),
      'The Order(s) should have been deleted.'
    );
  }

  /**
   * This test utility method runs a test as a test User to execute the batch.
   *
   * @param usr the User created for the test
   *
   */
  public static void testRunBatch(User usr) {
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

  /**
   * This test utility method asserts that the number of new Call Tasks inserted
   * is correct and that each Task has the correct field values.
   *
   * @param newCallTsksSize the number of new Call Tasks inserted
   */
  public static void assertNewCallTasks(Integer newCallTsksSize) {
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
