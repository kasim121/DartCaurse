// ❌ WITHOUT DIP

class WithoutDIPApiService {
  void getData() {
    print("Getting data from API");
  }
}

class WithoutDIPUserRepository {
  final WithoutDIPApiService apiService =
      WithoutDIPApiService();

  void getUser() {
    apiService.getData();
  }
}


// ✅ WITH DIP

abstract class DataSource {
  void getData();
}

class ApiService implements DataSource {
  @override
  void getData() {
    print("Getting data from API");
  }
}

class MockDataSource implements DataSource {
  @override
  void getData() {
    print("Getting mock data");
  }
}

class UserRepository {
  final DataSource dataSource;

  UserRepository(this.dataSource);

  void getUser() {
    dataSource.getData();
  }
}

void main() {
  // ❌ Without DIP
  var withoutDIP = WithoutDIPUserRepository();

  withoutDIP.getUser();

  print("");

  // ✅ With DIP
  var apiDataSource = ApiService();

  var repository = UserRepository(apiDataSource);

  repository.getUser();

  print("");

  // We can easily change the implementation
  var mockDataSource = MockDataSource();

  var testRepository = UserRepository(mockDataSource);

  testRepository.getUser();
}