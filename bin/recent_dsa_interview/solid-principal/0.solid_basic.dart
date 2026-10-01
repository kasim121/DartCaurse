/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"SOLID is five design principles for writing code that is easy to maintain and extend.

S: Single Responsibility - one class should have one reason to change.
O: Open Closed - open for extension, closed for modification.
L: Liskov Substitution - child should replace parent safely.
I: Interface Segregation - do not force unused methods.
D: Dependency Inversion - depend on abstraction, not concrete class.

Why interviewer cares: Flutter apps grow fast.
If I dump all logic in one widget or concrete class, changes become risky.
SOLID gives me a practical checklist for cleaner architecture.

I always explain with without/with example for each letter.
That is how I show real understanding."
==========================================================
*/

/*
SOLID is a set of five principles for designing maintainable and scalable software systems. 
The Single Responsibility Principle (SRP) ensures that each class has only one reason to change, 
focusing on a single responsibility. 
The Open/Closed Principle (OCP) states that software entities should be open for extension but closed for modification, 
allowing new features to be added without altering existing code. 
The Liskov Substitution Principle (LSP) ensures that subclasses can replace their base classes without affecting the program’s behavior. 
The Interface Segregation Principle (ISP) advises splitting large interfaces into smaller, 
specific ones so that classes are not forced to implement methods they don’t use. Finally, 
the Dependency Inversion Principle (DIP) promotes depending on abstractions rather than concrete implementations, 
making the code more flexible and testable. 
Together, these principles enhance code quality, making it easier to maintain, extend, and debug.

The SOLID principle are set of design principles in software development 
aimed at making software designs more understandable, flexible and maintainable. 

| Principle              | Description                                                                                         |
|------------------------|-----------------------------------------------------------------------------------------------------|
| **Single Responsibility** | A class should have only one reason to change.                                                   |
| **Open-Closed**           | Classes should be open for extension, but closed for modification.                               |
| **Liskov Substitution**   | Subtypes must be substitutable for their base types without altering the correctness of the program. |
| **Interface Segregation** | Avoid forcing classes to implement methods they don’t use; split large interfaces into smaller ones. |
| **Dependency Inversion**  | Depend on abstractions, not concrete implementations; use dependency injection.                  |


S — Single responsibility principle.
O — Open closed principle.
L — Liskov substitution principle.
I — Interface segregation principle.
D — Dependency Inversion principle.
*/
