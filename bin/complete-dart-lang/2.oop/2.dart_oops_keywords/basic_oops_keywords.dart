/*
============================================================
📌 DART OOP KEYWORDS — COMPLETE LIST
============================================================

This file lists ALL Object-Oriented Programming related
keywords used in Dart, with:
• Simple definition
• Purpose
• Interview-ready explanation

============================================================
*/

/*
============================================================
1️⃣ class
============================================================
*/

/// class
/// Blueprint to create objects.
/// Contains variables (fields) and methods (functions).

/// Interview line:
/// "A class defines the structure and behavior of objects."

/*
============================================================
2️⃣ object (implicit concept)
============================================================
*/

/// Object
/// Instance created from a class.
/// Dart does not have an `object` keyword — everything is an object.

/// Interview line:
/// "In Dart, everything is an object, including numbers and functions."

/*
============================================================
3️⃣ constructor
============================================================
*/

/// Constructor
/// Special function used to create and initialize an object.

/// Types:
/// • Default constructor
/// • Named constructor
/// • Factory constructor

/// Interview line:
/// "Constructors initialize objects when they are created."

/*
============================================================
4️⃣ this
============================================================
*/

/// this
/// Refers to the current object instance.

/// Used to:
/// • Differentiate fields from parameters
/// • Pass current object reference

/// Interview line:
/// "`this` refers to the current object in memory."

/*
============================================================
5️⃣ extends
============================================================
*/

/// extends
/// Used for inheritance.
/// Child class inherits behavior from parent class.

/// Interview line:
/// "`extends` allows code reuse via inheritance."

/*
============================================================
6️⃣ implements
============================================================
*/

/// implements
/// Used to implement an interface.
/// Forces the class to override ALL methods.

/// Interview line:
/// "`implements` enforces a contract without code reuse."

/*
============================================================
7️⃣ abstract
============================================================
*/

/// abstract
/// Used to define incomplete classes.
/// Cannot create object of abstract class.

/// Used when:
/// • You want base structure only
/// • You want to force implementation

/// Interview line:
/// "Abstract classes define what to do, not how."

/*
============================================================
8️⃣ mixin
============================================================
*/

/// mixin
/// Reusable class behavior without inheritance.

/// Why mixins exist:
/// • Avoid deep inheritance
/// • Share behavior safely

/// Interview line:
/// "Mixins allow behavior reuse without inheritance."

/*
============================================================
9️⃣ with
============================================================
*/

/// with
/// Used to apply mixins to a class.

/// Interview line:
/// "`with` applies mixin functionality to a class."

/*
============================================================
🔟 on
============================================================
*/

/// on
/// Restricts which classes a mixin can be applied to.

/// Interview line:
/// "`on` limits mixin usage to specific parent classes."

/*
============================================================
1️⃣1️⃣ interface (implicit)
============================================================
*/

/// Interface
/// Dart has NO `interface` keyword.
/// Any class can act as an interface.

/// Interview line:
/// "In Dart, every class can act as an interface."

/*
============================================================
1️⃣2️⃣ factory
============================================================
*/

/// factory
/// Constructor that can:
/// • Return existing objects
/// • Return subclass objects
/// • Control object creation

/// Interview line:
/// "Factory constructors control instance creation."

/*
============================================================
1️⃣3️⃣ static
============================================================
*/

/// static
/// Belongs to class, not object.
/// Shared across all instances.

/// Interview line:
/// "Static members belong to the class, not instances."

/*
============================================================
1️⃣4️⃣ final
============================================================
*/

/// final
/// Variable can be assigned only once.
/// Object may still be mutable.

/// Interview line:
/// "`final` means single assignment, not immutability."

/*
============================================================
1️⃣5️⃣ const
============================================================
*/

/// const
/// Compile-time constant.
/// Fully immutable.

/// Interview line:
/// "`const` creates compile-time immutable objects."

/*
============================================================
1️⃣6️⃣ late
============================================================
*/

/// late
/// Delays initialization.
/// Used when value is guaranteed later.

/// Interview line:
/// "`late` defers initialization but keeps non-null safety."

/*
============================================================
1️⃣7️⃣ get
============================================================
*/

/// get
/// Defines a getter method.
/// Accessed like a property.

/// Interview line:
/// "Getters expose computed values like fields."

/*
============================================================
1️⃣8️⃣ set
============================================================
*/

/// set
/// Defines a setter method.
/// Used to control updates.

/// Interview line:
/// "Setters allow controlled modification of data."

/*
============================================================
1️⃣9️⃣ _
============================================================
*/

/// _
//— Prefix makes members private to library (file).

/// Important:
/// Dart privacy is FILE-based, not class-based.

/// Interview line:
/// "In Dart, privacy is enforced at library level."

/*
============================================================
2️⃣0️⃣ covariant
============================================================
*/

/// covariant
/// Allows method parameters to accept subtype types.

/// Advanced keyword.
/// Rarely used.

/// Interview line:
/// "`covariant` relaxes type rules in overridden methods."

/*
============================================================
2️⃣1️⃣ operator
============================================================
*/

/// operator
/// Allows operator overloading.

/// Example:
/// operator +, -, ==

/// Interview line:
/// "Operators can be customized for classes."

/*
============================================================
2️⃣2️⃣ == (override)
============================================================
*/

/// ==
/// Used to compare object values.
/// Must be overridden for custom equality.

/// Interview line:
/// "Override == to compare object values."

/*
============================================================
2️⃣3️⃣ hashCode
============================================================
*/

/// hashCode
/// Used with ==
/// Required for Sets and Maps.

/// Interview line:
/// "Equal objects must have same hashCode."

/*
============================================================
2️⃣4️⃣ runtimeType
============================================================
*/

/// runtimeType
/// Returns actual type at runtime.

/// Interview line:
/// "`runtimeType` reveals object type at runtime."

/*
============================================================
2️⃣5️⃣ noSuchMethod
============================================================
*/

/// noSuchMethod
/// Called when undefined method/property is accessed.

/// Advanced / reflection-like.

/// Interview line:
/// "noSuchMethod handles missing members dynamically."

/*
============================================================
OOP PRINCIPLES (NOT KEYWORDS BUT MUST SAY)
============================================================
*/

/// Encapsulation → using private fields + getters/setters
/// Inheritance → using extends
/// Polymorphism → overriding methods
/// Abstraction → using abstract classes / interfaces

/*
============================================================
COMMON INTERVIEW CONFUSIONS
============================================================
*/
/*
❌ final ≠ immutable  
❌ implements ≠ extends  
❌ mixin ≠ inheritance  
❌ Dart has no interface keyword  
❌ private is file-level  


============================================================
FINAL INTERVIEW ONE-LINERS (GOLD)
============================================================

• "Dart uses class-based OOP with mixins and interfaces."
• "Inheritance is optional; composition is preferred."
• "Mixins avoid deep inheritance trees."
• "Privacy is library-based in Dart."
• "Factory constructors control object creation."

============================================================
END OF DART OOP KEYWORDS MASTER
============================================================
*/
