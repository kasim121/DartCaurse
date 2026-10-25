// extends = inherit a superclass's implementation.
// with = add mixin behavior.
// implements = implement all required members of a type.

class BaseRepository {
  void connect() => print('Connected');
}

abstract interface class Cacheable {
  void clearCache();
}

mixin RetrySupport {
  void retry() => print('Retrying');
}

class UserRepository extends BaseRepository
    with RetrySupport
    implements Cacheable {
  @override
  void clearCache() => print('Cache cleared');
}

void main() {
  final repository = UserRepository();

  repository.connect();    // Connected
  repository.retry();      // Retrying
  repository.clearCache(); // Cache cleared
}
