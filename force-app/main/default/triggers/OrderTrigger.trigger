trigger OrderTrigger on Order(before update, before delete) {
  OrderTriggerHandler handler = new OrderTriggerHandler(
    Trigger.isExecuting,
    Trigger.size
  );
  switch on Trigger.operationType {
    when BEFORE_UPDATE {
      handler.beforeUpdate(Trigger.new, Trigger.oldMap);
    }
    when BEFORE_DELETE {
      handler.beforeDelete(Trigger.old);
    }
  }
}
