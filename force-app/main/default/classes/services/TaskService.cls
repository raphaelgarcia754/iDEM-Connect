public with sharing class TaskService {
  public static void insertCallTasksForInactiveAccounts(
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
