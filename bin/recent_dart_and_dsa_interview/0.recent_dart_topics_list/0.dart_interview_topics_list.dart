/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"This file is my revision checklist for Dart interview topics.

I do not want to only memorize one-line definitions.
For every topic I practice a deeper speaking answer:
what it is, why it exists, without vs with, and one real Flutter use.

That way I can convince interviewer I understand concept deeply,
not only keywords.
I revise basics first, then OOP, async, SOLID, and patterns."
==========================================================
*/

/*
Dart Topics:
-bigint
-jit vs aot
-Null safety (String vs String?)
-Null assertion (!)
-Null coalescing (??)
-Null-aware operators (?. ??=)
-Sound null safety guarantees
-const vs final
-late
-var vs dynamic
-runes vs symbols
-regexp
-datetime, durations
-extensions
-mixins,with,on
-abstract vs interface vs implements 
-overloading vs overriding 
-typedef
-callback
-generics
-enums
-modulo %
-spread operator vs cascade operator 
-bitwise shift
-unary operator
-do while loop
-map for each loop
-throw
-try catch
-final vs finally in try catch
-functions and its types with parameters types
-Functions
-Arrow functions
-Optional positional parameters
-Optional named parameters
-Required parameters
-Default values
-Anonymous functions (lambdas)
-Higher-order functions
-dart inputs
-records and pattern
-oops
-collections
-async programming
-serialization vs desiarilization and json data structure
-Constructors (default, named, factory)
-Static members
-sealed classes 
copyWith()
-call()
-super
-this
-Synchronous vs asynchronous
async / await
-Future lifecycle & chaining
-Unawaited futures issue
-Future.wait / Future.any / -Future.timeout
-Completer usage & misuse
-Event queue vs Microtask queue
-Future.microtask
scheduleMicrotask
-Execution order
-Call Stack
-Timer based async logic
-Concurrency vs Parallelism
-event loop
Stream basics
Single-subscription vs Broadcast streams
StreamController lifecycle
StreamTransformer
async* and yield*
yield vs yield*
Stream error handling
Backpressure basics
Subscription memory leaks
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
DI
*/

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

/*
void main() {
  // ==========================================================
  // DART INTERVIEW TOPICS (ORDERED)
  // Each topic has a folder + explanation file under dart-interview/
  // Run any file: dart run <path-to-file.dart>
  // ==========================================================
  //
  // 1. DART BASICS                          → 1.dart-basics/
  // - dart inputs                          → 01_dart_inputs.dart
  // - var vs dynamic                       → 02_var_vs_dynamic.dart
  // - const vs final                       → 03_const_vs_final.dart
  // - late                                 → 04_late.dart
  // - unary operator                       → 05_unary_operator.dart
  // - modulo %                             → 06_modulo.dart
  // - bitwise shift                        → 07_bitwise_shift.dart
  // - do while loop                        → 08_do_while_loop.dart
  // - DateTime, Duration                   → 09_datetime_duration.dart
  // - BigInt                               → 10_bigint.dart
  // - runes vs symbols                     → 11_runes_vs_symbols.dart
  // - RegExp                               → 12_regexp.dart
  // - JIT vs AOT                           → 13_jit_vs_aot.dart
  //
  // 2. NULL SAFETY                         → 2.null-safety/
  // - Null safety (String vs String?)      → 01_null_safety.dart
  // - Null assertion (!)                   → 02_null_assertion.dart
  // - Null coalescing (??)                 → 03_null_coalescing.dart
  // - Null-aware operators (?. ??=)        → 04_null_aware_operators.dart
  // - Sound null safety guarantees         → 05_sound_null_safety.dart
  //
  // 3. FUNCTIONS                           → 3.functions/
  // - Functions and its types              → 01_functions_and_types.dart
  // - Required parameters                  → 02_required_parameters.dart
  // - Optional positional parameters       → 03_optional_positional.dart
  // - Optional named parameters            → 04_optional_named.dart
  // - Default values                       → 05_default_values.dart
  // - Arrow functions                      → 06_arrow_functions.dart
  // - Anonymous functions (lambdas)        → 07_anonymous_functions.dart
  // - Callback                             → 08_callback.dart
  // - Higher-order functions               → 09_higher_order_functions.dart
  // - typedef                              → 10_typedef.dart
  // - generics                             → 11_generics.dart
  //
  // 4. COLLECTIONS & OPERATORS             → 4.collections-operators/
  // - collections                          → 01_collections.dart
  // - map forEach loop                     → 02_map_foreach.dart
  // - spread vs cascade                    → 03_spread_vs_cascade.dart
  // - records and pattern                  → 04_records_and_patterns.dart
  // - enums                                → 05_enums.dart
  //
  // 5. OOPS                                → 5.oops/
  // - oops                                 → 01_oops.dart
  // - this                                 → 02_this.dart
  // - super                                → 03_super.dart
  // - Constructors                         → 04_constructors.dart
  // - Static members                       → 05_static_members.dart
  // - abstract vs interface vs implements  → 06_abstract_interface_implements.dart
  // - mixins, with, on                     → 07_mixins.dart
  // - overloading vs overriding            → 08_overloading_vs_overriding.dart
  // - extensions                           → 09_extensions.dart
  // - sealed classes                       → 10_sealed_classes.dart
  // - copyWith()                           → 11_copy_with.dart
  // - call()                               → 12_call.dart
  // - DI                                   → 13_dependency_injection.dart
  //
  // 6. ERROR HANDLING                      → 6.error-handling/
  // - throw                                → 01_throw.dart
  // - try catch                            → 02_try_catch.dart
  // - final vs finally                     → 03_final_vs_finally.dart
  // - try / catch / finally                → 04_try_catch_finally.dart
  // - on keyword                           → 05_on_keyword.dart
  // - Custom exceptions                    → 06_custom_exceptions.dart
  // - throw vs rethrow                     → 07_throw_vs_rethrow.dart
  // - StackTrace handling                  → 08_stacktrace.dart
  // - Result / Either pattern              → 09_result_either_pattern.dart
  // - What are Zones                       → 10_zones.dart
  // - runZoned                             → 11_run_zoned.dart
  // - runZonedGuarded                      → 12_run_zoned_guarded.dart
  // - Global error interception            → 13_global_error_interception.dart
  //
  // 7. ASYNC PROGRAMMING                   → 7.async-programming/
  // - Synchronous vs asynchronous          → 01_sync_vs_async.dart
  // - async / await                        → 02_async_await.dart
  // - event loop                           → 03_event_loop.dart
  // - Call Stack                           → 04_call_stack.dart
  // - Event queue vs Microtask queue       → 05_event_vs_microtask_queue.dart
  // - Execution order                      → 06_execution_order.dart
  // - Future.microtask                     → 07_future_microtask.dart
  // - scheduleMicrotask                    → 08_schedule_microtask.dart
  // - Future lifecycle & chaining          → 09_future_lifecycle_chaining.dart
  // - Unawaited futures issue              → 10_unawaited_futures.dart
  // - Future.wait / any / timeout          → 11_future_wait_any_timeout.dart
  // - Completer usage & misuse             → 12_completer.dart
  // - Timer based async logic              → 13_timer_async.dart
  // - Concurrency vs Parallelism           → 14_concurrency_vs_parallelism.dart
  //
  // 8. STREAMS                             → 8.streams/
  // - Stream basics                        → 01_stream_basics.dart
  // - Single-subscription vs Broadcast     → 02_single_vs_broadcast.dart
  // - StreamController lifecycle           → 03_stream_controller.dart
  // - async* and yield*                    → 04_async_star_yield.dart
  // - yield vs yield*                      → 05_yield_vs_yield_star.dart
  // - StreamTransformer                    → 06_stream_transformer.dart
  // - Stream error handling                → 07_stream_error_handling.dart
  // - Backpressure basics                  → 08_backpressure.dart
  // - Subscription memory leaks            → 09_subscription_memory_leaks.dart
  //
  // 9. DATA & PATTERNS                     → 9.data-patterns/
  // - serialization / JSON                 → 01_serialization_json.dart
  // - copyWith pattern                     → 02_copy_with_pattern.dart
  // - DI                                   → 03_dependency_injection.dart
  // - Equatable                            → 04_equatable.dart
}
*/