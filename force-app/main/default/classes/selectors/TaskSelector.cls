/**
 * This selector class contains methods with SOQL queries for Tasks.
 *
 */
public with sharing class TaskSelector {
  public static List<Task> getType() {
    return [
      SELECT Type
      FROM Task
    ];
  }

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
