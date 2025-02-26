/**
 * This service class contains a method for Tasks.
 *
 */
public with sharing class TaskService {
  /**
   * This service class inserts a Call Task for each inactive Account in a list, only
   * if the Account doesn't already have a Call Task.
   * It runs in an Unit of Work.
   *
   * @param listAccs the list of Accounts
   *
   */
  public static void insertCallTaskForInactiveAccountsNoCallTask(
    List<Account> listAccs
  ) {
    fflib_SObjectUnitOfWork uow = new fflib_SObjectUnitOfWork(
      new List<Schema.SObjectType>{ Task.SObjectType }
    );

    List<Task> tsks = TaskSelector.getWhatIdInAccountListTypeCall(listAccs);
    Set<Id> setTskWhatIds = new Set<Id>();
    for (Task tsk : tsks) {
      setTskWhatIds.add(tsk.WhatId);
    }

    Set<Id> setAccIds = new Set<Id>();
    for (Account acc : listAccs) {
      if (!setTskWhatIds.contains(acc.Id)) {
        setAccIds.add(acc.Id);
      }
    }

    List<Task> newTsks = new List<Task>();
    for (Id accId : setAccIds) {
      Task newTsk = new Task(
        WhatId = accId,
        Type = 'Call',
        Subject = 'Call',
        Status = 'Not Started',
        Priority = 'Normal',
        IsReminderSet = true,
        ReminderDateTime = DateTime.now().addDays(5)
      );
      newTsks.add(newTsk);
    }
    uow.registerNew(newTsks);
    uow.commitWork();
  }
}
