/*

==============================================================
Q: What is OOP and how have you used OOP in your project?
==============================================================

STANDARD DEFINITION
OOP means Object-Oriented Programming.
It is a way to write code using classes and objects.
A class is a blueprint. An object is a real instance.
Each object has data (fields) and behavior (methods).

OOP has four pillars:

1. Encapsulation
   Binding data and methods together in a class,
   and hiding the data from direct access.

2. Abstraction
   Hiding internal details and showing only what is needed.

3. Inheritance
   A child class acquires the properties and methods
   of a parent class.

4. Polymorphism
   One name, many forms.
   The same method behaves differently in different classes.

==============================================================
30 SECOND ANSWER
==============================================================

OOP is programming with classes and objects.
It has four pillars: encapsulation, abstraction,
inheritance, and polymorphism.

In my Maha eHRMS Flutter project, I used Clean Architecture
and BLoC. Models hide JSON parsing, repositories hide API
details, BLoC states extend a base state, and the use case
calls sendOtp() without knowing if it is API or mock.

==============================================================
FULL SPEAKING ANSWER  (1 to 2 minutes)
==============================================================

OOP stands for Object-Oriented Programming.
It is a programming approach where we organize code using
classes and objects. A class is a blueprint. An object is
created from that class. Objects hold data and behavior.

OOP has four main pillars: encapsulation, abstraction,
inheritance, and polymorphism.

In my Maha eHRMS Flutter project, I used Clean Architecture
with BLoC, and I used all four pillars in different layers.

First, encapsulation.
Encapsulation means binding data and methods together in a
class, and hiding the data from direct access.

For example, SendOtpResponse holds the response fields and
fromJson(). JSON parsing stays inside the model. BLoC and UI
do not parse JSON themselves.

Second, abstraction.
Abstraction means hiding internal details and showing only
what is needed.

For example, AuthRepository has sendOtp(). The use case
depends on this contract. It does not know if data comes
from Dio, a remote API, or a mock.

Third, inheritance.
Inheritance means a child class acquires the properties and
methods of a parent class.

For example, LoginState is the parent.
LoadingLoginState, SuccessLoginState, and ErrorLoginState
extend it. LoginEvent is the parent, SendOtpEvent extends it.
Common type is written once.

Fourth, polymorphism.
Polymorphism means one name, many forms.
The same method behaves differently in different classes.

For example, AuthRepositoryImpl and a mock repository both
implement AuthRepository. Both have sendOtp().
The use case still calls repository.sendOtp().
It does not care which implementation is used.

So in my project, OOP gave me data protection, hidden
details, code reuse, and loose coupling. That helped me
keep the app clean and easy to change.

==============================================================
*/


void main() {
  final fromApi = SendOtpUseCase(ApiAuthRepository());
  final fromDemo = SendOtpUseCase(DemoAuthRepository());
  const mobile = '9876543210';

  print('--- API repository ---');
  _printResult(fromApi(mobile));

  print('--- Demo repository ---');
  _printResult(fromDemo(mobile));

  final controller = AuthController(sendOtp: fromApi);
  print('--- UI (Send OTP screen) ---');
  print(render(controller.submit(mobile)));

  final storage = SecureStorageService();
  storage.write('session_hint', 'otp_sent');
  print('--- Secure storage ---');
  print(storage.read('session_hint'));
}

void _printResult(OtpSentResult? result) {
  if (result == null) {
    print('Failed');
    return;
  }
  print(result.label);
}

// Encapsulation: wrap data and methods in one class. Hide direct access.
class OtpSentResult {
  final bool success;
  final String message;
  const OtpSentResult({required this.success, required this.message});
  String get label => success ? 'OK: $message' : 'Fail: $message';
}

class SendOtpRequest {
  final String mobileNo;
  const SendOtpRequest({required this.mobileNo});
  Map<String, dynamic> toJson() => {
        'request': {'mobileNo': mobileNo},
      };
}

class SendOtpResponse {
  final bool success;
  final String message;
  const SendOtpResponse({required this.success, required this.message});
  factory SendOtpResponse.fromJson(Map<String, dynamic> json) {
    dynamic msg = json['message'];
    while (msg is Map && msg.containsKey('message')) {
      msg = msg['message'];
    }
    final messageStr = msg is String ? msg : '';
    return SendOtpResponse(
      success: json['success'] == true,
      message: messageStr,
    );
  }
  OtpSentResult toResult() =>
      OtpSentResult(success: success, message: message);
}

class ApiClient {
  ApiClient._();
  static final ApiClient instance = ApiClient._();
  Map<String, dynamic> postSendOtp(Map<String, dynamic> body) {
    final mobile = (body['request'] as Map?)?['mobileNo'] ?? 'unknown';
    return {
      'statusCode': 200,
      'status': 'success',
      'success': true,
      'message': 'OTP sent to $mobile',
      'data': null,
    };
  }
}

// Abstraction: hide the implementation. Show only sendOtp().
abstract class AuthRepository {
  Map<String, dynamic> sendOtp(SendOtpRequest request);
}

class SendOtpUseCase {
  final AuthRepository repository;
  SendOtpUseCase(this.repository);
  OtpSentResult? call(String mobileNo) {
    final raw = repository.sendOtp(SendOtpRequest(mobileNo: mobileNo));
    return SendOtpResponse.fromJson(raw).toResult();
  }
}

// Inheritance: child class acquires the parent using extends.
abstract class LoginState {}

class LoadingLoginState extends LoginState {}

class SuccessLoginState extends LoginState {
  final OtpSentResult result;
  SuccessLoginState(this.result);
}

class ErrorLoginState extends LoginState {
  final String message;
  ErrorLoginState(this.message);
}

class AuthController {
  final SendOtpUseCase sendOtp;
  AuthController({required this.sendOtp});
  LoginState submit(String mobileNo) {
    try {
      final result = sendOtp(mobileNo);
      if (result == null) return ErrorLoginState('Invalid response');
      return SuccessLoginState(result);
    } catch (e) {
      return ErrorLoginState(e.toString());
    }
  }
}

// Polymorphism: same method, many forms, based on the object.
class ApiAuthRepository implements AuthRepository {
  @override
  Map<String, dynamic> sendOtp(SendOtpRequest request) {
    return ApiClient.instance.postSendOtp(request.toJson());
  }
}

class DemoAuthRepository implements AuthRepository {
  @override
  Map<String, dynamic> sendOtp(SendOtpRequest request) {
    return {
      'statusCode': 200,
      'status': 'success',
      'success': true,
      'message': 'Demo OTP for ${request.mobileNo}',
      'data': null,
    };
  }
}

abstract class SecureStorageInterface {
  void write(String key, String value);
  String? read(String key);
}

class SecureStorageService implements SecureStorageInterface {
  final Map<String, String> _memory = {};
  @override
  void write(String key, String value) => _memory[key] = value;
  @override
  String? read(String key) => _memory[key];
}

String render(LoginState state) {
  if (state is LoadingLoginState) return 'Sending OTP...';
  if (state is SuccessLoginState) return state.result.label;
  if (state is ErrorLoginState) return 'Error: ${state.message}';
  return 'No data';
}
