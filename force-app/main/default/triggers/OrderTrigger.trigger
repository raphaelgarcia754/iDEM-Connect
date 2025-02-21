trigger OrderTrigger on Order(before update) {
  OrderTriggerHandler handler = new OrderTriggerHandler(
    Trigger.isExecuting,
    Trigger.size
  );
  switch on Trigger.operationType {
    when BEFORE_UPDATE {
      handler.beforeUpdate(Trigger.new, Trigger.oldMap);
    }
  }
}
