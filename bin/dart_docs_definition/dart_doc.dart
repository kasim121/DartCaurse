/*

Easy Layer
Variables and Data Types: Understanding int, double, String, bool, and dynamic.
Control Flow: if-else, switch-case, loops (for, while, do-while).
Functions: Defining and calling functions, optional parameters, and default values.
Null Safety: Understanding ?, !, and late for null-safe programming.
Collections: Lists, Sets, Maps, and basic operations.
String Manipulation: String interpolation, splitting, trimming, and other methods.
Basic Classes and Objects: Creating classes, constructors, and accessing properties/methods.
Basic Exception Handling: Using try-catch-finally for error handling.

Medium Layer
OOP Concepts: Encapsulation, inheritance, polymorphism, and abstract classes.
Mixins: Reusing code across classes without inheritance.
Asynchronous Programming: Future, async, await, and Stream.
Named and Anonymous Functions: Using lambda functions and closures.
Operators and Overloading: Arithmetic, comparison, logical, and custom operator overloading.
Enums: Using enumerated types for fixed sets of values.
Generics: Type-safe programming with <T> in collections and methods.
Extensions: Adding functionality to existing classes without inheritance.
Custom Exception Handling: Creating and throwing custom exceptions.
Packages and Libraries: Importing, creating, and using Dart packages.

Hard Layer
Isolates: Using isolates for parallel execution in heavy computational tasks.
Streams: Working with asynchronous streams, managing events, and stream controllers.
Deep Understanding of Null Safety: Complex scenarios with nullable types.
Reflection: Dynamically accessing and modifying object properties/methods.
Higher-Order Functions: Functions that take or return other functions.
Advanced Generics: Generic constraints and bounded type parameters.
Type System: Covariance, contravariance, and reified generics.
Data Serialization: Working with JSON, XML, and other data formats.
Memory Management: Understanding Dart's garbage collection and final/const optimizations.
Interop: Calling native platform-specific code (e.g., using FFI or platform channels in Flutter).

*/
//==========

/*
Dart is a Programming language, which helps to create UI and servers & more

Codebase:
The complete body of source code for a software program.

Compilation Process:
Compilation is basically converting the code compiling  the code from human readability format to machine understandable format.

JIT: 
When you are coding your program then Dart uses the JIT compiler.During Development Dart uses JIT 
compiler which allows for fast iteration and immediate feedback. I mean you can change your code and 
see the result without waiting for lengthy compilation.

AOT: 
When you want everybody to use your program then Dart uses the AOT compiler.
When it's time to deploy your Dart app you can use the AOT compiler. 
The AOT compiler compiles your Dart code into an optimized native machine. 
This result is faster inexecution and improved performance making your applications really efficient.

SDK:
A kit for software development using programming languages.Var: Instead of typing int, String we use var to create the 
variable


? => Indicates that a value can be null.
! => Asserts that a value cannot be null at that point.

?? => Provides an optional fallback value if the left-hand value is null.


Coupling
Coupling is the level of dependency between classes, where high coupling makes code harder to change and test.

Decoupling
Decoupling is the process of reducing the dependency between classes, making the code easier to change and test.
Difference between Coupling and decoupling
Decoupling is generally preferred because it reduces dependencies between classes, making the code more flexible, 
easier to maintain, and simpler to test. High coupling can make changes in one part of the code impact others, 
which complicates updates and increases the risk of bugs.

Dependency Injection
Dependency Injection is important because it reduces tight coupling between classes, 
making the code more modular and easier to maintain. It allows for easier testing since you can replace dependencies with 
mock objects or stubs, 
facilitating unit tests


Dart Asynchronous programming:

Asynchronous programming allows tasks to run in the background without blocking the main program, 
enabling multiple tasks to be processed simultaneously


synchronous operation: A synchronous function performs operations in sequence,

An asynchronous function allows for operations to be performed in a non-blocking way. This means that the function can start a task, 
then move on to other tasks without waiting for the first one to finish. In Dart, 
asynchronous functions use Future and await to handle these kinds of operations.

Concurrency(async/await):
In Dart :In Dart, the event loop is a key component of its concurrency model, 
where asynchronous tasks are scheduled and executed one at a time on a single thread, ensuring that the application remains 
responsive.

async and await
To interact with asynchronous results, we  use the async and await keywords.

async: async keyword is used  before a function's body to mark it as asynchronous.
await : await keyword is used to get the completed result of an asynchronous expression. The await keyword only works within 
an async function.



Parallelism (isolates):

In Dart, parallelism is achieved using isolates. An isolate is an independent worker thread with its own memory heap. 
Isolates run in parallel with the main program, which allows you to take advantage of multi-core processors. 
Isolates don't share memory and communicate with each other by passing messages.

Isolate: Isolates run in parallel, Isolate gives the ability to run things in parallel. 
One isolate doesn't care about what the other one is doing at any given time they can both run at full speed. 
The isolates are harder to set up but also the only way to deal with.
Isolates in Flutter help in the following ways, particularly when handling large or computationally heavy tasks:

Offloading Heavy Computation: Isolates allow you to run complex or time-consuming computations (such as sorting, 
filtering, or processing large data) on a separate thread. 
This prevents blocking the main UI thread, ensuring that the app remains responsive and smooth during heavy processing.

Parallel Processing: By running tasks in parallel, 
isolates can significantly reduce the time taken to process large datasets or perform complex calculations, 
as multiple isolates can work on different parts of the task simultaneously.
Avoiding UI Jank: Long-running tasks on the main thread can cause UI lag or jank. 
By offloading such tasks to an isolate, the UI thread is freed up to maintain smooth scrolling, animations, and responsiveness.

Handling Expensive Network Requests: If you need to fetch large datasets or perform resource-heavy network operations, 
isolates can handle these requests in the background without interrupting the user interface.
Memory Management: Although isolates themselves are memory-heavy, they can be used to break large computations into smaller 
tasks, 
which are handled in separate isolates. This can help you manage memory better by isolating and managing the load more 
efficiently.

Non-blocking UI: Since isolates run in their own memory space and do not share state with the main isolate, 
they prevent potential performance issues and race conditions when doing complex operations.
In summary, isolates help improve performance by running long-running or computationally expensive tasks asynchronously in 
parallel to the main UI thread, 
ensuring that the user interface remains fluid and responsive.

Downloading for heave files or large file data:
For background file downloading with notifications, flutter_downloader is the best choice.
For flexible, customizable file downloads with progress tracking, dio is highly recommended.
Use isolates to offload heavy computations post-download if needed.

Isolates are like when I talk to you and also play around dash here. I can do those things in parallel.
The UI is freezed when you run a heavy task and  the solution for that is Isolates: When you span an isolate, 
when you run a different thread the main UI will still be running, 
and your calculation and every process will be happening on a different core different thread, It runs in a parallel manner.

Note: Dart is a single-threaded language by default. This makes programming easy but also limited. 
In case we need more than one thread then we can use the Isolates which can compute on another thread. 

Use Isolate.run() to perform a single computation on a separate thread.
Use Isolate.spawn() to create an isolate that will handle multiple messages over time, or a background.

In most cases, Isolate.run is the recommended API to run processes in the background.
Isolate.exit()
Isolate.spawn(
ReceivePort
SendPortConcurrency on the web


All Dart apps can use async-await, Future, and Stream for non-blocking, interleaved computations. The Dart web platform, 
however, does not support isolates. 
Dart web apps can use web workers to run scripts in background threads similar to isolates. 
Web workers' functionality and capabilities differ somewhat from isolates, though.
For instance, when web workers send data between threads, they copy the data back and forth. 
Data copying can be very slow, though, especially for large messages. 
Isolates do the same, but also provide APIs that can more efficiently transfer the memory that holds the message instead.
Creating web workers and isolates also differs. 
You can only create web workers by declaring a separate program entrypoint and compiling it separately. 
Starting a web worker is similar to using Isolate.spawnUri to start an isolate. You can also start an isolate with 
Isolate.spawn, 
which requires fewer resources because it reuses some of the same code and data as the spawning isolate. 
Web workers don't have an equivalent API.


Future and Future Builder


Future is One-time Completion
Futures(One-time Completion): Futures are used for handling one-time asynchronous tasks, like fetching data from a 
server or reading a file. 
Future complete with either a result or an error after the task is done.


FutureBuilder :A FutureBuilder in Flutter listens to a Future and rebuilds its UI based on the future's 
current state (loading, success, or error).

 FutureBuilder can be used for fetching data from a database/API or a file.
Two Ways to Work with Futures:
await: This waits for the Future’s result, letting you write asynchronous code in a clean, sequential way.
.then(): Adds a callback that executes when the Future completes, useful for chaining tasks or handling the 


Stream and Stream Builder 

Stream is a continuous flow of data.
Streams:Streams are used for handling a sequence of asynchronous events that can be listened to and processed over time. 
Stream allows users to manage data like user actions or real-time updates as they arrive while keeping the app responsive.
Stream is perfect for real-time scenarios. For example, 
you can listen to changes in a user's location or a chat app’s incoming messages, 
updating the UI as new data appears.
StreamBuilder: A Flutter widget that listens to a Stream and rebuilds its UI based on new data or events emitted by the Stream.
 StreamBuilder can be used for implementing a stopwatch or a real-time chat application.
Two Processing Methods:
await for loop: This waits for each item and processes it in order, good for simpler, one-off data flows.
listen() method: Adds a listener that reacts to each new item immediately, ideal for continuous data or event streams.

Two Stream Types:
Single-subscription: Used when only one listener is needed, like reading data from a file.
Broadcast: Allows multiple listeners to watch the same stream, useful for app-wide events that need to be handled in multiple 
places.


typedef helps you define a simpler name for a complex function type, making your Dart code more understandable and 
easier to maintain.


Generators
When you need to lazily produce a sequence of values, consider using a generator function. 
Dart has built-in support for two kinds of generator functions:
Synchronous generator: Returns an Iterable object.
To implement a synchronous generator function, mark the function body as sync*, and use yield statements to deliver values:

sync*
This is used for synchronous generator functions that return an Iterable.
yield: Used to yield a single value from the function.
yield*: Used to delegate yielding to another synchronous iterable or generator function.


Asynchronous generator: Returns a Stream object.
To implement an asynchronous generator function, mark the function body as async*, and use yield statements to deliver values:

async*
This is used for asynchronous generator functions that return a Stream.
yield: Used to yield a single value asynchronously (after some asynchronous operation).
yield*: Used to delegate yielding to another asynchronous stream or generator function.


Future Chaining: The practice of linking multiple Futures together using .then() 
to execute a sequence of asynchronous operations.


Completer vs. Future: A Completer allows manual completion of a Future, while a Future typically resolves automatically after an asynchronous operation.



Completer:
Darts Event Loop supports most types of asynchronous operations through futures and streams, but those two alone cannot handle every scenario. 
For advance control of futures we use completer.




Dart Event Loop:In Dart, the event loop is a key component of its concurrency model, 
where asynchronous tasks are scheduled and executed one at a time on a single thread, 
ensuring that the application remains responsive.

The event loop handles each asynchronous operation one by one on the single main thread, 
but it doesn't block UI updates or other operations.

The event loop allows Dart to run tasks asynchronously in a non-blocking manner, 
making it efficient for IO-bound operations like API calls or UI updates without freezing the application.

App Started
App running, waiting for tasks to complete...
Fetching weather data...
Displaying temperature...
Weather data fetched
Temperature displayed


Event Queue:The event queue is a list of events waiting to be done, like clicks or messages, 
that the event loop will take care of.
	

Async and yield in dart with code
In Dart, async and yield are used in asynchronous programming. 
The async keyword is used to mark a function as asynchronous, 
allowing it to use the await keyword to pause execution until a Future is complete. 
The yield keyword, on the other hand, is used within a generator function to produce a sequence of values lazily.

Spread : 

var a = [0,1,2,3,4]; 
var b = [6,7,8,9]; 
var c = [...a,5,...b]; print(c); // prints: [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]

Cascade Operator: 

Dart has a special cascade operator (..) which allows us to make a sequence of operations on the same object. 
To chain operations on the same object in other programming languages, 
we usually need to create a fluent API in which each method returns the current object. 
The cascade operator in Dart makes this requirement unnecessary. 
Methods can still be chained even though they don’t return the current object. 
The cascade operator also supports field access

Generative constructors: Creates new instances and initializes instance variables.
Default constructors: Used to create a new instance when a constructor hasn't been specified. 
It doesn't take arguments and isn't named.
Named constructors: Clarifies the purpose of a constructor or allows the creation of multiple constructors for the same class.
Constant constructors: Creates instances as compile-type constants.
Factory constructors: Either creates a new instance of a subtype or returns an existing instance from cache.
Redirecting constructor: Forwards calls to another constructor in the same class

Extension
In Dart, an extension is a way to add new functionality to existing classes without modifying their original code or 
creating a subclass. 
Extensions enable you to define custom methods, getters, and other utilities for classes, 
even if you don't own or can't alter the source code.

Optional Parameter
Required Positional Parameters: Standard parameters that must be passed in the correct order.
Optional Positional Parameters: Parameters enclosed in square brackets [] that can be omitted and 
have default values if not provided.
Named Parameters: Parameters enclosed in curly braces {} that are specified by name, making the function call more readable; 
can be required or optional.
Default Parameters: Parameters that are given default values, used when no argument is provided.

Multiple inheritance and multilevel inheritance?
Multiple Inheritance
Definition: A class inherits from more than one parent class.
Example: class C extends A, B { ... }
Dart: Dart does not support multiple inheritance directly. Instead, 
it uses mixins to allow a class to inherit behaviors from multiple classes.

Multilevel Inheritance
Definition: A chain of inheritance where a class is derived from another derived class, creating a hierarchy.
Example: class C extends B and class B extends A
Dart: Multilevel inheritance is supported in Dart.


Factory constructors create multiple constructors?
Yes, a factory constructor in Dart can act as multiple constructors by conditionally returning different instances. 
Although you can’t define multiple factory constructors directly with different names, 
you can use parameters within a single factory constructor to decide what instance to return.



final
final, once a value is assigned to it, you cannot assign a new value to the same variable. And final values known at runtime.



const, once a value is assigned to it, you cannot assign a new value to the same variable. And final values known at runtime.



final and const : 
const and final, once a value is assigned to them, you cannot assign a new value to the same variable. 
The key difference is that const values known at compile time, final values known at runtime.




Optional Variables / Nullable Variables:
In Dart, optional and nullable variables allow for greater flexibility when dealing with variables that may not always have a 
value.



Rune:
In Dart, Runes represent Unicode code points. They are a way to handle characters from any language, 
including special symbols and emojis, which are all represented as Unicode code points.



Switch Case:
Switch Did Not allow using relational operators (like ==, !=) until Dart 3



Parameter vs Arguments: 
A parameter is a variable in a method definition.
When a method is called, the arguments are the data you pass into the method's parameters.
Arguments are passed while parameters are received.
Parameter is the variable in the declaration of the function.
A parameter is the variable listed inside the parentheses in the function definition.
Argument is the actual value of this variable that gets passed to the function.
An argument is the value that is sent to the function when it is called.



Positional Arguments:
(which depends on the position in side methods, we need to match everything carefully, otherwise it will type give error)



Named Arguments:
(In Named arguments you don't have to pass the position anymore, you just have to match the named)




Records & Patterns:




Data Serialization
Serialization

1. Serialization (Dart Object → JSON)
Serialization converts a Dart object into a JSON string or a map, which is helpful for transferring data over the network or 
saving it locally.
2. Deserialization (JSON → Dart Object)
Deserialization converts JSON data into Dart objects, making it easier to work with data in a structured format.

Serialization: Converts Dart objects to JSON format using toJson.
Deserialization: Converts JSON data to Dart objects using fromJson.

JSON Serialization: Converting JSON data to Dart objects and vice versa.
Using json_serializable Package: Automating JSON serialization and deserialization with json_serializable.
Handling Complex Data Structures: Managing and serializing complex nested data structures.
This list provides a comprehensive overview of topics and subtopics related to networking in Flutter, 
covering everything from basic HTTP requests to advanced topics like WebSockets and GraphQL.


In Dart, .when is used with Future to handle different completion states (success or error) with a concise syntax, 
while .then allows you to execute code when the future completes successfully; for example, 
future.then((value) => print(value)).catchError((error) => print(error)); handles success and error cases.

*/



