sealed class Failure {
  const Failure(this.message);

  final String message;
}

final class LocalDatabaseFailure extends Failure {
  const LocalDatabaseFailure(super.message);
}
