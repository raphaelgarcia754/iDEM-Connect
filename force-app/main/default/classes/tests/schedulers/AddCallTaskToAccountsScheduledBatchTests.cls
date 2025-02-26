/**
 * This test class contains a positive tests for the batch scheduler.
 *
 */
@isTest
private class AddCallTaskToAccountsScheduledBatchTests {
  /**
   * This test method verifies that the correct scheduled Batch Job is executed.
   *
   */
  @isTest
  static void testScheduledJob() {
    // GIVEN
    // Test data setup
    Test.startTest();
    AddCallTaskToInactiveAcctsScheduledBatch callTskScheduledBatch = new AddCallTaskToInactiveAcctsScheduledBatch();
    String cronExp = '0 0 0 ? 1/1 MON#1 *';
    System.schedule(
      'Add Call Task to inactive Accounts Batch Job',
      cronExp,
      callTskScheduledBatch
    );

    // WHEN
    // All asynchronous processes are run synchronously
    Test.stopTest();

    // THEN
    // Verify that the Batch Job has been executed
    List<AsyncApexJob> executedBatchJobs = [
      SELECT JobType, CronTriggerId, ApexClass.Name
      FROM AsyncApexJob
    ];

    CronTrigger jobDetail = [
      SELECT CronJobDetail.Name
      FROM CronTrigger
      WHERE Id = :executedBatchJobs[0].CronTriggerId
    ];

    System.assertEquals(
      'ScheduledApex',
      executedBatchJobs[0].JobType,
      'The Job type of the executed Job should be ScheduledApex'
    );
    System.assertEquals(
      'AddCallTaskToInactiveAcctsScheduledBatch',
      executedBatchJobs[0].ApexClass.Name,
      'The Classe Name of the executed Scheduled Job should be AddCallTaskToInactiveAcctsScheduledBatch'
    );
    System.assertEquals(
      'Add Call Task to inactive Accounts Batch Job',
      jobDetail.CronJobDetail.Name,
      'The Job Name of the executed Scheduled Job should be Add Call Task to inactive Accounts Batch Job'
    );
    System.assertEquals(
      'BatchApex',
      executedBatchJobs[1].JobType,
      'The Job Type of the executed Batch Job should be BatchApex'
    );
    System.assertEquals(
      'AddCallTaskToInactiveAccountsBatch',
      executedBatchJobs[1].ApexClass.Name,
      'The Class Name of the executed Batch Job should be AddCallTaskToInactiveAccountsBatch'
    );
  }
}
