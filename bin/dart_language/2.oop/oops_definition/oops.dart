/*
OOPS:(Object Oriented Programming System/Structure)

OOPs is a programming paradigm or methodology.
Programming methodology is an approach to solve a problem using programming language or also we can say Its a method to solve a problem using tools and techniques that an available to us to following some approaches:
Programming Paradigm
Procedural Paradigm
Functional Paradigm
Structural Paradigm

OOPS stands for object oriented programming Structure or system, OOPs is an approach to solve a problem using programming language. print('Congratulations! You guessed the number in $attempts attempts.');

Oop is a programming paradigm that uses “object” to represent data and methods. It allows you to structure your code in a way that is modular, reusable, and easier to maintain.



There are main 6 pillars of OOPS are:
1.Classes
2.Objects & Methods & Constructors
3.Inheritance
4.Polymorphism
5.Abstraction
6.Encapsulation                               


====================================================================================================

1.Class : 

Classes is used to maintain variable, methods,constructors, 
nested classes and objects that should be encapsulated or reused by list or an object.
Class is a collection of objects. Class is not real world entity. It just a template or blue print or 
prototype.

Note: Class does not occupy memory.

===================================================================================================

2.Object & Methods: 

    Objects:

    Object is an instance of class, which contains the memory. Object is real world entity.
    Object consist of
    1.Identity: Name, 
    2.State/Attribute: Color, breed, age
    3.Behavior: Eat(), Run()

    Methods : 

    Method is set of codes which performs the particular task.
    Advantages of Methods are:
    Code reusablity
    Code Coptimization

    Constructors : 
    
    Constructor is similar to methods having the same name as that of class name. constructor does not have return type. Not even void.
    There are three types of constructors in Dart Programming Language:

    Default constructor.
    Parameterized constructor.
    Named constructor.


=====================================================================================================
3.Inheritance : 

Inheritance is the procedure by which one child class object  acquires all the properties and behavior of the parent class.
Inheritance is used to reuse the code.
Inheritance is a concept which is achieved by using the extends keyword.
Properties and methods of the super class can be accessed by the sub class.
Class Dog extends class Animal{} means Dog is sub class and Animal is super class.
The sub class can have its own properties and methods.

Why Dart Does Not Support Multiple Inheritance?
Dart does not support multiple inheritance because it can lead to ambiguity. 
For example, if class Apple inherits class Fruit and class Vegetable, then there may be two methods with the same name eat. 
If the method is called, then which method should be called? 
This is the reason why Dart does not support multiple inheritance.

Types Of Inheritance In Dart

Single Inheritance:
In this type of inheritance, a class can inherit from only one class. 
In Dart, we can only extend one class at a time.

Multilevel Inheritance:
In this type of inheritance, a class can inherit from another class and that class can also inherit from another class. 
In Dart, we can extend a class from another class which is already extended from another class.

Hierarchical Inheritance: 
In this type of inheritance, parent class is inherited by multiple subclasses. For example, 
the Car class can be inherited by the Toyota class and Honda class.

Multiple Inheritance: In this type of inheritance, a class can inherit from multiple classes. 
Dart does not support multiple inheritance. For e.g. Class Toyota extends Car, Vehicle {} is not allowed in Dart.

==================================================================================================================

4.Polymorphism:

As name suggest many form, 
Water has many forms for eg. solid, liquid, gas.

Shape: circle, rectangle, square.
We Achive Method Overloading through Compile Time Polymorphism:
We Achive Method Overriding through Runtime Polymorphism:

Method Overloading:

We can create multiple methods and method name should be same.
And all methods should be in a same class.
And arguments should be different.
-number of arguments.
-type of arguments.
-sequence of arguments.

Method Overriding:
We can create multiple methods and method name should be same.
And all methods should be in a diffrent class.
And arguments should be same.
-number of arguments.
-type of arguments.
-sequence of arguments.
-(Inheritance) Is-A relation

Advantage Of Polymorphism In Dart
Subclasses can override the behavior of the parent class.
It allows us to write code that is more flexible and reusable.


Inheritance and Polymorphism helps  in code reusablity. 


============================================================================================================
5.Abstraction:
Data Hiding
Encapsulation
Tightly coupled

Abstraction: is a process of hiding the implementation details and showing only essential functionality to the user.

Abstract Class
Abstract classes are classes that cannot be initialized. It is used to define the behavior of a class that can be inherited by other classes. An abstract class is declared using the keyword abstract.
You can create an object of concrete classes, but you cannot create an object of abstract classes.

Abstract Method
An abstract method is a method that is declared without an implementation. It is declared with a semicolon (;) instead of a method body.

Subclasses of an abstract class must implement all the abstract methods of the abstract class. It is used to achieve abstraction in the Dart programming language.

Key Points To Remember
An interface is a contract that defines the capabilities of a class.
Dart has no keyword interface, but you can use class or abstract class to declare an interface.
Use abstract class to declare an interface.
A class can extend only one class but can implement multiple interfaces.
Using the interface, you can achieve multiple inheritance in Dart.
It is used to achieve abstraction.

Key Points To Remember
You can’t create an object of an abstract class.
It can have both abstract and non-abstract methods.
It is used to define the behavior of a class that other classes can inherit.
Abstract method only has a signature and no implementation.

===============================================================================================================

6.Encapsulation: is a mechanism of wrapping the data(variable and method) together in a single unit.

How To Achieve Encapsulation In Dart?
Encapsulation can be achieved by:
Declaring the class properties as private by using underscore(_).
Providing public getter and setter methods to access and update the value of private property.
Note: Dart doesn’t support keywords like public, private, and protected. Dart uses _ (underscore) to make a property or method private. The encapsulation happens at library level, not at class level.

Why Encapsulation Is Important?
Data Hiding: Encapsulation hides the data from the outside world. It prevents the data from being accessed by the code outside the class. This is known as data hiding.
Testability: Encapsulation allows you to test the class in isolation. It will enable you to test the class without testing the code outside the class.
Flexibility: Encapsulation allows you to change the implementation of the class without affecting the code outside the class.
Security: Encapsulation allows you to restrict access 

=======================================================================================================================
Static In Dart

If you want to define a variable or method that is shared by all instances of a class, you can use the static keyword. Static members are accessed using the class name. It is used for memory management.

Key Points To Remember
Static members are accessed using the class name.
All instances of a class share static members.

=======================================================================================================================

Enum In Dart
An enum is a special type that represents a fixed number of constant values. An enum is declared using the keyword enum followed by the enum’s name

Advantages Of Enum In Dart
It is used to define a set of named constants.
Makes your code more readable and maintainable.
It makes the code more reusable and makes it easier for developers

Characteristics Of Enum
It must contain at least one constant value.
Enums are declared outside the class.
Used to store a large number of constant values.

===================================================================================================================

Mixins?

In Dart, a mixin, defined with the with keyword, enables code reuse across multiple class hierarchies by adding functionality to classes without inheritance, allowing for flexible, modular design since Dart doesn’t support multiple inheritance directly.

===================================================================================================================

The super keyword in Dart allows a subclass to access methods, properties, or constructors of its superclass.

It's a way for child classes to call or extend functionality from their parent classes.

It promotes code reuse, keeps code clean, and allows subclasses to add or modify functionality without duplicating code.

*/