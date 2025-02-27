/**
 * This selector class contains methods with SOQL queries for Tasks.
 *
 */
public with sharing class TaskSelector {
  /**
   * This selector method contains an SOQL query to get the Type field from
   * Tasks.
   * 
   * @return a list of Tasks
   *
   */
  public static List<Task> getType() {
    return [
      SELECT Type
      FROM Task
    ];
  }

  /**
   * This selector method contains an SOQL query to get all useful fields
   * from Call type Tasks when their subject is not related to tests.
   *
   * @return a list of Tasks
   * 
   */
  public static List<Task> getAllDataTypeCallSubjectNotTest() {
    return [
      SELECT
        Id,
        WhatId,
        Type,
        Subject,
        Status,
        Priority,
        IsReminderSet,
        ReminderDateTime
      FROM Task
      WHERE Type = 'Call' AND Subject != 'TestCall'
    ];
  }

  /**
   * This selector method contains an SOQL query to get Call type Tasks related
   * Account Ids when they are in a list of Accounts.
   *
   * @return a list of Tasks
   * @param listAccs the list of Accounts
   *
   */
  public static List<Task> getWhatIdInAccountListTypeCall(
    List<Account> listAccs
  ) {
    return [
      SELECT WhatId
      FROM Task
      WHERE WhatId IN :listAccs AND Type = 'Call'
    ];
  }
}
