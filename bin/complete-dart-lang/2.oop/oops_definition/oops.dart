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

Objects & Methods & Constructors: Objects are instances of classes; methods define actions; constructors 
initialize objects.

Inheritance: A mechanism where a new class inherits properties and methods from an existing class.

Polymorphism: The ability of a class to take on multiple forms, allowing methods to behave differently based on 
the object.

Abstraction: Hiding complex implementation details and showing only essential features to the user.

Encapsulation: Bundling data and methods that operate on the data within a single unit, and restricting access to 
some of the object's components.



Abstract Class vs Interface
When you explicitly declare a class as abstract, it becomes an abstract class. 
An abstract class can have abstract methods (methods without implementation) as well as concrete methods 
(methods with implementation). The purpose of an abstract class is to provide a blueprint for other 
classes to extend and implement the abstract methods.

If a class does not declare the abstract keyword but contains abstract methods, 
it effectively acts as an interface. In Dart, every class can act as an interface, 
even without the explicit interface keyword.

Unlike interfaces, mixins can add functionality (methods, fields), while interfaces only define method signatures.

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

/*
Type	                Description
Single Inheritance	  A class inherits from one parent class.
Hierarchical	        Multiple classes inherit from a single parent class.
Mixins	              Add functionalities to multiple classes without creating parent-child relationships.
Hybrid	              Combination of single inheritance and mixins.
Composition	          Classes use other classes' functionalities through properties.
Interfaces	          Classes can implement other classes' methods.
*/


==================================================================================================================

4.Polymorphism:

As name suggest many form, 
Water has many forms for eg. solid, liquid, gas.

Shape: circle, rectangle, square.
We Achive Method Overloading through Compile Time Polymorphism:
We Achive Method Overriding through Runtime Polymorphism:

Overloading: (Compile Time)
Same method name, different parameters (Dart uses named/default parameters to simulate this).

Overriding: (Run Time)
Same method name, same parameters, but the implementation is provided in the subclass instead of the 
parent class.


============================================================================================================

5.Abstraction: is a process of hiding the implementation details and showing only essential functionality to the user.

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

If you want to define a variable or method that is shared by all instances of a class, you can use the static keyword.
Static members are accessed using the class name. It is used for memory management.

Key Points To Remember
Static members are accessed using the class name.
All instances of a class share static members.

=======================================================================================================================



*/