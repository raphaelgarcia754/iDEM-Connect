public class AddCallTaskToInactiveAcctsScheduledBatch implements Schedulable {
  public void execute(SchedulableContext schedulableContext) {
    AddCallTaskToInactiveAccountsBatch callTskBatch = new AddCallTaskToInactiveAccountsBatch();
    Database.executeBatch(callTskBatch);
  }
}
