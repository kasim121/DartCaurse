/*
Abstraction is the process of hiding implementation details and exposing only the essential features of an object.
In Dart, abstraction is implemented using abstract classes.
*/

abstract class Authentication {
  Future<void> login(String username, String password);

  // Common validation method
  bool validate(String input) {
    return input.isNotEmpty;
  }
}

class EmailAuthentication implements Authentication {
  @override
  Future<void> login(String email, String password) async {
    if (!validate(email) || !validate(password)) {
      throw Exception("Invalid email or password.");
    }
    print("Logging in with Email: $email");
    // Simulate API call for email login
    await Future.delayed(Duration(seconds: 1));
    print("Email login successful!");
  }

  @override
  bool validate(String input) {
    // TODO: implement validate
    throw UnimplementedError();
  }
}

class GoogleAuthentication implements Authentication {
  @override
  Future<void> login(String username, String password) async {
    print("Logging in with Google...");
    // Simulate API call for Google login
    await Future.delayed(Duration(seconds: 1));
    print("Google login successful!");
  }

  @override
  bool validate(String input) {
    // TODO: implement validate
    throw UnimplementedError();
  }
}

class FacebookAuthentication implements Authentication {
  @override
  Future<void> login(String username, String password) async {
    print("Logging in with Facebook...");
    // Simulate API call for Facebook login
    await Future.delayed(Duration(seconds: 1));
    print("Facebook login successful!");
  }

  @override
  bool validate(String input) {
    // TODO: implement validate
    throw UnimplementedError();
  }
}
