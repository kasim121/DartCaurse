/*
DART LOGIC + INTERVIEW PRACTICE CHECKLIST
Aligned with: DART — BASIC → ADVANCED → SENIOR ROADMAP
SECTION 1 — DART FUNDAMENTALS & DATA TYPES
What is Dart
Dart SDK
Dart VM
Dart language goals (client-optimized, UI-first)
Dart compilation (JIT vs AOT)
Built-in data types
var vs dynamic
final vs const
late keyword
Type inference
Null safety (String vs String?)
Null assertion (!)
Null coalescing (??)
Null-aware operators (?. ??=)
Sound null safety guarantees
Codebase
Why Flutter uses Dart
BigInt
SECTION 2 — CONTROL FLOW & FUNCTIONS
if / else
switch
for / while / do-while
break / continue
assert
Functions
Arrow functions
Optional positional parameters
Optional named parameters
Required parameters
Default values
Anonymous functions (lambdas)
Higher-order functions
Closures
Pure functions
SECTION 3 — CORE DART OOPS (LEVEL 1–2)
Classes & objects
Constructors (default, named, factory)
Static members
Inheritance
Abstract classes
Interfaces (implements)
Mixins
with keyword
Method overriding
Covariant keyword
Composition vs inheritance
Equality (== vs identical)
hashCode contract
Immutability patterns
Polymorphism
Abstraction
Encapsulation
SECTION 4 — ENUMS, GENERICS & TYPE SYSTEM
Enum basics
Enhanced enums
Enum with values and methods
Generic classes
Generic methods
Type constraints (extends)
Why generics matter
Generic API design
Runes
SECTION 5 — MODERN DART FEATURES (DART 3+)
Extension methods
Extensions on nullable types
Records and destructuring
Pattern matching (switch / if-case)
Sealed classes
Exhaustive switch checking
Typedefs (function & callback aliases)
SECTION 6 — ASYNC, FUTURE & EVENT LOOP (CRITICAL)
Synchronous vs asynchronous
async / await
Future lifecycle & chaining
Unawaited futures issue
Future.wait / Future.any / Future.timeout
Completer usage & misuse
Event queue vs Microtask queue
Future.microtask
scheduleMicrotask
Execution order
Call Stack
Timer based async logic
Concurrency vs Parallelism

An event loop is a loop that runs continuously in the background, picking up tasks one by one and executing them in order. It handles three types of tasks — microtasks like Future callbacks which run first, then event queue tasks like network responses, timers and user gestures, and finally render tasks where Flutter draws the UI every 16ms. This cycle repeats forever and is what keeps your app alive and responsive.

//Dart
void main() {
  print('1. main starts');

  // Microtask queue - runs first, highest priority
  Future.microtask(() => print('2. microtask'));

  // Event queue - runs after microtasks
  Future.delayed(Duration.zero, () => print('3. event queue'));

  // Timer - event queue
  Future.delayed(Duration(seconds: 1), () => print('4. timer - event queue'));

  print('5. main ends');
}
//Flutter
class _MyWidgetState extends State<MyWidget> {
  @override
  void initState() {
    super.initState();

    print('1. initState starts');

    // Microtask - highest priority
    Future.microtask(() => print('3. microtask'));

    // Event queue
    Future.delayed(Duration.zero, () => print('4. event queue'));

    // Render task - runs after frame is drawn
    WidgetsBinding.instance.addPostFrameCallback((_) {
      print('5. frame rendered - render task');
    });

    print('2. initState ends');
  }

  @override
  Widget build(BuildContext context) {
    print('--- build - Flutter drawing UI ---');
    return Container();
  }
}



SECTION 7 — STREAMS DEEP DIVE
Stream basics
Single-subscription vs Broadcast streams
StreamController lifecycle
StreamTransformer
async* and yield*
yield vs yield*
Stream error handling
Backpressure basics
Subscription memory leaks
SECTION 8 — ISOLATES & PARALLELISM
What are isolates
Isolate lifecycle
SendPort / ReceivePort
Message passing model
Serialization cost
Isolate.spawn vs compute
UI isolate vs background isolate
When NOT to use isolates
Why no shared-memory multithreading



SECTION 9 — ZONES, ERRORS & API DESIGN
What are Zones
runZoned
runZonedGuarded
Global error interception
try / catch / finally
on keyword
Custom exceptions
throw vs rethrow
StackTrace handling
Result / Either pattern
copyWith pattern
SECTION 10 — MEMORY, PERFORMANCE & RUNTIME
Heap vs Stack
Garbage collection
Object allocation cost
const canonicalization
Closure memory leaks
Performance best practices
Dart VM internals
JIT vs AOT in practice
Hot reload vs hot restart
DevTools CPU profiler
DevTools memory profiler
SECTION 11 — PACKAGES, TESTING & SECURITY
pubspec.yaml
Dependencies vs dev_dependencies
Version constraints
Semantic versioning
build_runner
json_serializable
freezed
library / part / export / import
Designing reusable Dart packages
Unit testing
Testing Futures
Testing Streams
fake_async / time control
Mocking
Obfuscation
Secure coding practices
SECTION 12 — ARCHITECTURE & INTERVIEW
SOLID principles in Dart
Singleton Pattern
Coupling
Decoupling
Dependency Injection



// -------------------------------------------------------
// WHAT IS DEPENDENCY INJECTION?
// -------------------------------------------------------
// A dependency is when one class needs another class to work.
// For example, UserRepository needs ApiService to fetch data.
// Here ApiService is a dependency of UserRepository.
//
// Now the question is how does UserRepository get ApiService?
//
// Option 1: It creates it itself         --> tightly coupled (bad)
// Option 2: Someone passes it from outside --> loosely coupled (good)
//
// Passing the dependency from outside is called Dependency Injection.
//
// Benefits:
// - Easy to test  : swap real service with mock in tests
// - Easy to swap  : change implementation without touching the class
// - Easy to scale : manage all dependencies from one place
// -------------------------------------------------------

// -------------------------------------------------------
// STEP 1: WITHOUT DI (Bad approach - tightly coupled)
// -------------------------------------------------------
// ApiService is created INSIDE UserRepository
// Problem: cannot test, cannot swap, tightly coupled

class ApiService {
  String fetchUser() => 'Real User from API';
}

class UserRepository {
  final ApiService _api = ApiService(); // hardcoded inside

  String getUser() => _api.fetchUser();
}

// Usage
void withoutDI() {
  final repo = UserRepository();
  print(repo.getUser()); // Real User from API
  // Problem: cannot swap ApiService with mock for testing
}

// -------------------------------------------------------
// STEP 2: WITH DI (Good approach - loosely coupled)
// -------------------------------------------------------
// ApiService is passed FROM OUTSIDE
// Benefit: easy to test, easy to swap, loosely coupled

// Step 2a: Define a contract (abstract class)
abstract class IApiService {
  String fetchUser();
}

// Step 2b: Real implementation
class RealApiService implements IApiService {
  @override
  String fetchUser() => 'Real User from API';
}

// Step 2c: Mock implementation for testing
class MockApiService implements IApiService {
  @override
  String fetchUser() => 'Mock User for Testing';
}

// Step 2d: Repository accepts dependency from outside
class UserRepositoryDI {
  final IApiService _api;

  UserRepositoryDI(this._api); // injected from outside

  String getUser() => _api.fetchUser();
}

// Usage
void withDI() {
  // In production - inject real service
  final prodRepo = UserRepositoryDI(RealApiService());
  print(prodRepo.getUser()); // Real User from API

  // In testing - inject mock service
  final testRepo = UserRepositoryDI(MockApiService());
  print(testRepo.getUser()); // Mock User for Testing

  // Same class, different behavior - no code change inside
}

// -------------------------------------------------------
// STEP 3: SERVICE LOCATOR using get_it (Real Flutter approach)
// -------------------------------------------------------
// In real Flutter projects we use get_it package
// It acts as a central registry for all dependencies
// Register once, use anywhere without passing through constructors

// pubspec.yaml
// dependencies:
//   get_it: ^7.6.0

// import 'package:get_it/get_it.dart';
// final getIt = GetIt.instance;

// void setupDI() {
//   // Register services
//   getIt.registerSingleton<IApiService>(RealApiService());
//   getIt.registerFactory<UserRepositoryDI>(
//     () => UserRepositoryDI(getIt<IApiService>()),
//   );
// }

// void main() {
//   setupDI(); // register all dependencies at app startup
//   runApp(MyApp());
// }

// Then anywhere in your app:
// final repo = getIt<UserRepositoryDI>();
// print(repo.getUser());

// -------------------------------------------------------
// MAIN - Run all examples
// -------------------------------------------------------
void main() {
  print('--- Without DI ---');
  withoutDI();

  print('--- With DI ---');
  withDI();
}

// -------------------------------------------------------
// OUTPUT
// -------------------------------------------------------
// --- Without DI ---
// Real User from API
// --- With DI ---
// Real User from API
// Mock User for Testing

// -------------------------------------------------------
// SUMMARY
// -------------------------------------------------------
// Dependency    = when one class needs another class to work
// Injection     = passing that dependency from outside
// Without DI    = class creates its own dependency (tightly coupled)
// With DI       = dependency is passed from outside (loosely coupled)
// get_it        = popular package to manage DI in Flutter apps
// Benefit       = easy to test, easy to swap, easy to scale


Avoiding shared mutable state
Race conditions
Clean API design
Why Flutter uses Dart
Project explanation (architecture + decisions)
CV-aligned preparation
Writing logic in front of interviewer
Dart & Flutter live coding rounds
Communication clarity
Salary negotiation
SECTION 13 — CLEAN ARCHITECTURE & REPOSITORY PATTERN (DART)
What is Clean Architecture
Why Clean Architecture is used
Clean Architecture layers
Presentation layer
Domain layer
Data layer
Entities vs Models
Use cases (Interactors)
Repository pattern
Abstract repositories (contracts)
Concrete repository implementations
Data sources (remote / local)
Dependency inversion principle in Dart
Dependency injection (manual vs injectable)
Error handling across layers
Result / Either pattern in repositories
Mapping DTO ↔ Entity
Testability benefits
Common Clean Architecture mistakes in Flutter/Dart
SECTION 14 — MVC & MVVM ARCHITECTURAL PATTERNS (DART / FLUTTER)
What is MVC (Model–View–Controller)
MVC responsibilities breakdown
Model
View
Controller
MVC data flow
MVC advantages
MVC drawbacks in Flutter
What is MVVM (Model–View–ViewModel)
MVVM responsibilities breakdown
Model
View
ViewModel
MVVM data flow
Two-way vs one-way data binding
MVVM advantages
MVVM drawbacks in Flutter
MVC vs MVVM comparison
Why Flutter does not enforce MVC or MVVM
How MVVM is commonly adapted in Flutter
View → Widget
ViewModel → State management (Provider / Riverpod / Bloc)
When MVC makes sense (small apps, demos)
When MVVM makes sense (medium apps)
SECTION 15 — ARRAY / LIST LOGIC (DART IMPLEMENTATION)
Find index of an element in a list
Basic list indexing (0–9 list, access 5th index)
Rotate array (left / right rotation)
Remove all zeros from list
Find second largest element
Find missing number in a sequence
Count number frequency using Map
Two-sum / pair sum problem
Map & List transformation examples
Collection if / collection for
Spread operator (...)
Immutable & unmodifiable collections
SECTION 16 — NUMBER & MATH LOGIC
Sum of digits
Reverse a number
Swap two numbers without temp variable
Division without using division operator
Increment & decrement value every 5 seconds (Timer logic)
Prime Numbers
Fibonacci Series
SECTION 17 — STRING & CHARACTER LOGIC
Reverse string
Reverse words in a string
Palindrome check
Count character frequency
Add asterisk in string
Add asterisk at even positions
Replace or strike characters at specific positions
Balanced brackets check
SECTION 18 — LOGICAL / PUZZLE QUESTIONS
Cut pizza into 8 pieces in 3 attempts (logical reasoning)




*/