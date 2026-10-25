
// ============================================================
// TOPIC: DEPENDENCY INJECTION (DI)
// ============================================================
//
// DEFINITION:
// Dependency Injection is a technique in which a class receives
// the objects it depends on from outside instead of creating them
// internally.
//
// REAL-WORLD EXAMPLE:
// A UserViewModel needs a UserRepository to fetch user data.
//
// Here, UserViewModel receives UserRepository through its
// constructor. This is called Constructor Injection.
//
// ============================================================

// Dependency class
class UserRepository {
  void fetchUsers() {
    print('Fetching users from API...');
  }
}

// UserViewModel depends on UserRepository.
class UserViewModel {
  final UserRepository repository;

  // Constructor Injection:
  // The repository is supplied from outside.
  UserViewModel(this.repository);

  void loadUsers() {
    repository.fetchUsers();
  }
}

void main() {
  // Step 1: Create the dependency.
  final repository = UserRepository();

  // Step 2: Inject the dependency into UserViewModel.
  final viewModel = UserViewModel(repository);

  // Step 3: Use the ViewModel.
  viewModel.loadUsers();
}

// OUTPUT:
// Fetching users from API...
//
// KEY POINTS:
// 1. UserViewModel depends on UserRepository.
// 2. UserViewModel does not create its own repository.
// 3. The dependency is provided through the constructor.
// 4. This makes it easier to replace the repository implementation.
// 5. In Flutter, DI is commonly used with Provider, Riverpod,
//    GetIt, and other dependency management approaches.
