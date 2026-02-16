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

void main() {
  List<int> list = [10, 20, 30, 40];

  int index = list.indexOf(30);//using indexOf to find index of value
  int value = list[2];//using index accessing value

  print(index); // 2
  print(value); // 30
}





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
