// ============================================================
// TOPIC: COMPOSITION, AGGREGATION, AND ASSOCIATION
// ============================================================
//
// These are object relationships used in object-oriented design.
//
// IMPORTANT:
// Dart does not have special keywords for these relationships.
// They are identified by how objects relate to each other,
// particularly ownership, lifecycle, and interaction.
//
// ============================================================
// 1. COMPOSITION — STRONG OWNERSHIP
// ============================================================
//
// DEFINITION:
// Composition represents a has-a relationship in which an object
// owns another object as one of its components.
//
// REAL-WORLD EXAMPLE:
// A House has Rooms.
//
// In this example, House creates and owns its Room component.
// This models composition-style ownership.

class Room {
  void display() {
    print('Room exists');
  }
}

class House {
  // House creates its own Room component.
  final Room room = Room();

  void display() {
    room.display();
    print('House exists');
  }
}

// ============================================================
// 2. AGGREGATION — INDEPENDENT OBJECTS
// ============================================================
//
// DEFINITION:
// Aggregation represents a has-a relationship in which an object
// references another object that can exist independently.
//
// REAL-WORLD EXAMPLE:
// A Department has Teachers.
//
// A Teacher can exist independently of a Department.
// Department receives an existing Teacher object.

class Teacher {
  final String name;

  Teacher(this.name);

  void display() {
    print('Teacher: $name');
  }
}

class Department {
  final Teacher teacher;

  // Department receives an independently created Teacher.
  Department(this.teacher);

  void display() {
    teacher.display();
    print('Department exists');
  }
}

// ============================================================
// 3. ASSOCIATION — OBJECTS INTERACT
// ============================================================
//
// DEFINITION:
// Association represents a relationship in which objects
// interact with or know about each other.
//
// REAL-WORLD EXAMPLE:
// A Student uses a Library.
//
// The Student can exist without the Library.
// The Library can also exist without the Student.
//
// Here, the Student receives a Library reference when borrowing
// a book. This demonstrates an association between the objects.

class Library {
  void borrowBook() {
    print('Book borrowed from library');
  }
}

class Student {
  final String name;

  Student(this.name);

  void borrowBookFrom(Library library) {
    // Student interacts with Library.
    library.borrowBook();
    print('$name borrowed a book');
  }
}

// ============================================================
// MAIN
// ============================================================

void main() {
  // ---------------- COMPOSITION ----------------
  print('--- Composition ---');

  final house = House();
  house.display();

  // ---------------- AGGREGATION ----------------
  print('\n--- Aggregation ---');

  // Teacher is created independently.
  final teacher = Teacher('Rahul');

  // Department receives the existing Teacher object.
  final department = Department(teacher);
  department.display();

  // The same Teacher remains accessible independently.
  teacher.display();

  // ---------------- ASSOCIATION ----------------
  print('\n--- Association ---');

  final student = Student('Aman');
  final library = Library();

  // Student interacts with Library.
  student.borrowBookFrom(library);
}

// OUTPUT:
//
// --- Composition ---
// Room exists
// House exists
//
// --- Aggregation ---
// Teacher: Rahul
// Department exists
// Teacher: Rahul
//
// --- Association ---
// Book borrowed from library
// Aman borrowed a book
//
// ============================================================
// QUICK REVISION
// ============================================================
//
// Composition:
// One object owns another as a component.
//
// Aggregation:
// One object references another object that can exist independently.
//
// Association:
// Objects interact with or know about each other.
//
// IMPORTANT DISTINCTION:
// Aggregation and composition are both forms of association.
// Association is the broader relationship.
//
// These classifications depend on the intended object model.
// Merely creating an object inside a class or passing an object
// through a constructor does not automatically determine the
// relationship's ownership semantics.
