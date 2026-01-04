// /*================================================================================
// INTERVIEW MASTER FILE (FINAL – PRINCIPAL LEVEL)
// ORDER: BASIC → ADVANCED
// DART → FLUTTER → ASYNC → STATE → ARCH → SECURITY → PERFORMANCE → DEPLOYMENT → DSA
// ================================================================================*/

// /*===============================================================================
// =============================== 1. DART (CORE) ===================================
// ===============================================================================*/

// /*------------------------- BASIC DART -----------------------------------------*/
// 1. What is Dart?
// Dart is a client-optimized programming language used by Flutter for building fast
// and scalable UI applications using AOT and JIT compilation.

// 2. Why Dart for Flutter?
// • AOT → fast release builds
// • JIT → hot reload
// • Simple async model for UI safety
// • Predictable performance

// 3. AOT vs JIT
// AOT: Ahead-of-Time → native code, fast startup, release mode
// JIT: Just-in-Time → hot reload, debug mode

// 4. var vs dynamic
// var: Type inferred once and fixed
// dynamic: Type checked at runtime

// 5. final vs const
// final: Runtime constant
// const: Compile-time constant, widget reuse, better performance

// 6. BigInt
// Used when integer values exceed 64-bit limits

// /*------------------------- OPERATORS ------------------------------------------*/
// 7. Cascade operator (..)
// Allows multiple operations on the same object
// Example: controller..clear()..dispose()

// 8. Spread operator (...)
// Expands collections into another collection

// 9. Extension methods
// Add functionality to existing classes without inheritance

// /*------------------------- NULL SAFETY ----------------------------------------*/
// 10. Null Safety
// String → non-null
// String? → nullable
// ! → force unwrap
// ?? → default value
// late → initialized later, non-null

// /*------------------------- FUNCTIONS ------------------------------------------*/
// 11. Optional Parameters
// Named {} and positional [] parameters

// 12. Typedef
// Creates alias for function signatures

// /*------------------------- ASYNC PROGRAMMING ----------------------------------*/
// 13. Future
// Single asynchronous result, completes once

// 14. Stream
// Multiple asynchronous values over time

// 15. Future vs Stream
// Future → one-time
// Stream → continuous

// 16. async / await
// Improves async code readability

// /*------------------------- EVENT LOOP -----------------------------------------*/
// 17. Event Loop
// Manages async execution using:
// • Microtask Queue (higher priority)
// • Event Queue (normal async)

// Execution order:
// main → microtasks → events

// 18. Completer
// Manually completes a Future when work finishes

// /*------------------------- ZONES ----------------------------------------------*/
// 19. Zones
// Execution contexts that intercept async operations and errors globally
// Used for logging, crash reporting, and global error handling

// /*------------------------- ISOLATES -------------------------------------------*/
// 20. Isolates
// Independent workers with separate memory and event loops
// Used for heavy computation
// No shared memory

// 21. Why Dart has no multithreading?
// To avoid race conditions and UI crashes
// Uses isolates with message passing

// 22. Concurrency vs Parallelism
// Concurrency: Tasks progress together
// Parallelism: Tasks run simultaneously (isolates)

// /*------------------------- OOPS -----------------------------------------------*/
// 23. OOPS
// Encapsulation, Inheritance, Polymorphism, Abstraction

// 24. Abstract class
// Defines a contract, cannot be instantiated

// 25. Interface
// Any class can act as interface using implements

// 26. Mixins
// Reuse behavior without inheritance using with

// 27. Factory constructor
// Controls object creation, may return existing instance

// 28. Singleton Pattern
// Ensures only one instance exists

// 29. Lazy Singleton / Spinning Factory
// Instance created only when first accessed
// Improves startup performance

// /*------------------------- SOLID ---------------------------------------------*/
// 30. SOLID Principles
// S: Single Responsibility
// O: Open/Closed
// L: Liskov Substitution
// I: Interface Segregation
// D: Dependency Inversion

// 31. Dependency Injection
// Providing dependencies from outside instead of creating them inside

// 32. Coupling vs Decoupling
// Loose coupling improves testability and maintenance

// /*------------------------- OBSERVER PATTERN -----------------------------------*/
// 33. Observer Pattern
// Observable notifies observers on state change

// Flutter mapping:
// Observable → ChangeNotifier / Stream / ValueNotifier
// Observer → Consumer / StreamBuilder / ValueListenableBuilder

// /*------------------------- NOTIFIERS ------------------------------------------*/
// 34. ValueNotifier vs ChangeNotifier
// ValueNotifier → single value, lightweight
// ChangeNotifier → complex state, manual notifyListeners()

// /*------------------------- GENERATORS -----------------------------------------*/
// 35. Iterable Generator
// sync* + yield

// 36. Stream Generator
// async* + yield

// /*------------------------- SERIALIZATION --------------------------------------*/
// 37. Serialization
// Object → JSON

// 38. Deserialization
// JSON → Object

// /*------------------------- ADVANCED DART --------------------------------------*/
// 39. Memory Management in Dart
// • Automatic garbage collection
// • Isolates prevent shared-memory leaks

// 40. Mutable vs Immutable Objects
// • Immutability improves predictability
// • Essential for state management

// 41. Equality in Dart
// == → value equality
// identical() → reference equality
// hashCode → required for collections

// 42. Error Handling Strategy
// • try/catch for local errors
// • Future.error for async chains
// • Zone for global async errors

// /*===============================================================================
// =============================== 2. FLUTTER (CORE) ================================
// ===============================================================================*/

// /*------------------------- BASIC FLUTTER --------------------------------------*/
// 1. What is Flutter?
// Google UI framework for building cross-platform apps using Dart
// and its own rendering engine (Skia / Impeller)

// 2. Flutter Advantages
// Single codebase, hot reload, high performance, custom UI

// 3. Flutter Architecture
// Widgets → Framework → Engine → Embedder → Platform

// 4. main() vs runApp()
// main(): Dart entry point
// runApp(): Loads root widget into Flutter engine

// 5. WidgetApp vs MyApp
// WidgetsApp: low-level app wrapper
// MyApp: custom root widget returning MaterialApp

// 6. Material vs Cupertino
// Material → Android UI
// Cupertino → iOS UI

// 7. pubspec.yaml
// Manages dependencies, assets, fonts, app version

// 8. Package vs Plugin
// Package: Dart-only
// Plugin: Dart + native code

// /*------------------------- LIFECYCLE ------------------------------------------*/
// 9. Flutter App Lifecycle
// resumed → inactive → paused → detached

// 10. Stateful vs Stateless
// Stateless: immutable UI, no internal state
// Stateful: mutable state

// 11. Stateful Lifecycle
// createState → initState → didChangeDependencies → build →
// setState → didUpdateWidget → deactivate → dispose

// 12. Hot Reload vs Hot Restart
// Hot Reload: preserves state
// Hot Restart: resets state

// /*------------------------- BUILD & CONTEXT ------------------------------------*/
// 13. Why initial build is slow?
// • Dart compilation
// • Asset loading
// • Dependency resolution
// • Engine warm-up

// 14. BuildContext pitfalls
// • Using context in initState
// • Using context after dispose
// • Wrong context for navigation

// /*------------------------- UI CORE --------------------------------------------*/
// 15. Scaffold inside Scaffold
// Not recommended due to UI conflicts

// 16. Row vs Column
// Row → horizontal
// Column → vertical

// 17. MainAxis vs CrossAxis
// Main: layout direction
// Cross: perpendicular direction

// 18. Flexible vs Expanded
// Flexible: shares space
// Expanded: takes remaining space

// 19. Spacer
// Flexible empty space

// 20. SafeArea
// Avoids system UI overlap

// /*------------------------- BUILDERS -------------------------------------------*/
// 21. Builder
// 22. LayoutBuilder
// 23. FutureBuilder
// 24. StreamBuilder
// 25. ValueListenableBuilder
// 26. AnimatedBuilder
// 27. ListView.builder
// 28. GridView.builder
// 29. PageView.builder

// /*------------------------- TREE SYSTEM ----------------------------------------*/
// 30. Widget Tree
// Immutable UI blueprint

// 31. Element Tree
// Mutable runtime structure

// 32. Render Tree
// Layout and painting

// 33. Overlay Tree
// Dialogs, tooltips, menus

// 34. InheritedWidget
// Low-level state propagation
// Provider is built on top of InheritedWidget

// /*------------------------- KEYS -----------------------------------------------*/
// 35. Keys
// Preserve widget identity during rebuilds

// Key Pitfalls:
// • Avoid overusing GlobalKey
// • Expensive and breaks tree optimization

// /*------------------------- STATE MANAGEMENT -----------------------------------*/
// 36. Why state management?
// Separates UI from business logic, enables scalability

// 37. When NOT to use state management?
// • Local UI state
// • Temporary widget state

// 38. Provider
// ChangeNotifier + notifyListeners()

// 39. Selector
// Rebuilds only selected values

// 40. Bloc vs Cubit
// Bloc: events + states
// Cubit: states only

// 41. BlocBuilder vs BlocListener vs BlocConsumer
// BlocBuilder → UI rebuild
// BlocListener → side effects
// BlocConsumer → both

// 42. Equatable
// Value-based equality for states

// 43. Freezed
// Immutable models and union states

// 44. Riverpod
// Compile-time safety, no BuildContext

// /*------------------------- ARCHITECTURE ---------------------------------------*/
// 45. Unidirectional Data Flow
// State flows down, events flow up

// 46. State Types
// • Local UI State
// • Feature State
// • App / Global State

// 47. Clean Architecture (Flutter)
// Presentation → Domain → Data
// Widgets belong only in Presentation

// 48. Repository Pattern
// Abstracts API and data sources
// Improves testability

// /*------------------------- NAVIGATION -----------------------------------------*/
// 49. Navigator 1.0
// Imperative, stack-based navigation

// 50. Navigator 2.0
// Declarative, state-driven navigation

// 51. NavigationKey
// Navigate without BuildContext

// 52. Deep Linking
// Open specific screen via URL

// /*------------------------- SECURITY -------------------------------------------*/
// 53. Authentication vs Authorization
// Authentication: who you are
// Authorization: what you can access

// 54. JWT
// Stateless authentication token

// 55. Secure Token Storage
// flutter_secure_storage (encrypted)

// 56. Certificate Pinning
// Protects against MITM attacks
// HTTPS alone is not sufficient

// 57. Android vs iOS App Signing
// Android → Keystore (.jks)
// iOS → Certificates + provisioning profiles

// 58. Client Trust Model
// Flutter client is untrusted
// Backend must validate everything

// 59. Root / Jailbreak Detection
// Used for banking & sensitive apps

// 60. Environment Management
// Secrets via env files and CI
// Never hardcode keys

// 61. Interceptors
// Modify requests and responses globally

// /*------------------------- PERFORMANCE ----------------------------------------*/
// 62. Flutter Rendering Pipeline
// Build → Layout → Paint → Composite

// 63. UI Jank & Frame Budget
// 16ms per frame (60fps)

// 64. RepaintBoundary
// Limits repaint area to improve performance

// 65. Image Optimization
// Resize, cache, decode efficiently

// 66. compute() vs Isolate.spawn
// compute → short background work
// Isolate.spawn → long-running tasks

// 67. Why use const?
// Widget reuse, fewer rebuilds

// 68. DevTools
// Inspector, CPU, memory, network

// 69. Rebuild optimization
// • const widgets
// • Selector
// • Avoid rebuilding large trees

// 70. Memory leaks
// Dispose controllers, cancel streams, stop timers

// /*------------------------- ANIMATIONS -----------------------------------------*/
// 71. Implicit animations
// AnimatedContainer

// 72. Explicit animations
// AnimationController

// 73. Hero animation
// Shared widget transition

// 74. Physics-based animation
// SpringSimulation

// /*------------------------- RESPONSIVENESS -------------------------------------*/
// 75. MediaQuery
// Actual device size

// 76. LayoutBuilder
// Parent constraints

// 77. Responsive vs Adaptive
// Responsive → resize layout
// Adaptive → device-specific layouts

// /*------------------------- PLATFORM & DEPLOYMENT ------------------------------*/
// 78. Method Channel
// Flutter ↔ Native communication

// 79. Isolates in Flutter
// compute() for heavy tasks

// 80. Flavors
// Dev / Staging / Prod

// 81. CI/CD
// GitHub Actions

// 82. Production issue tracking
// Firebase Crashlytics, Sentry, Zone-based capture

// 83. App size optimization
// flutter build appbundle --release --obfuscate --split-debug-info

// 84. Play Store Release Steps
// Sign app → shrink code → build appbundle

// /*===============================================================================
// =============================== 3. DSA ==========================================
// ===============================================================================*/
// Reverse string
// Reverse words
// Duplicate items
// Second max element
// Frequency count
// Balanced brackets
// Index-based access
// Division without operator
// Star pattern
// Path sum pair

// DSA Patterns:
// • Two Pointer
// • Sliding Window
// • Hashing
// • Stack-based problems

// Time vs Space Complexity
// Applied to pagination, caching, state updates

// /*===============================================================================
// END OF FILE (FINAL – PRINCIPAL LEVEL)
// ===============================================================================*/



//Recent Interview
 