/**
 * This scheduled batch instanciates the batch in order to be executed at a specified
 * time and frequency.
 *
 */
public class AddCallTaskToInactiveAcctsScheduledBatch implements Schedulable {
  public void execute(SchedulableContext schedulableContext) {
    AddCallTaskToInactiveAccountsBatch callTskBatch = new AddCallTaskToInactiveAccountsBatch();
    Database.executeBatch(callTskBatch);
  }
}
