/**
 * This trigger calls a method of an instantiated handler, depending 
 * on the type of operation in its execution context.
 *
 */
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
