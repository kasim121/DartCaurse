// ============================================================
// FILE: map_list_example.dart
// TOPIC: Map and List in Dart
// ============================================================

// DEFINITION:
//
// List:
// A List is an ordered collection of elements.
// It allows duplicate values and uses indexes starting from 0.
//
// Map:
// A Map stores data as key-value pairs.
// Each key must be unique.

// ============================================================
// EXAMPLE 1: LIST
// ============================================================

void main() {
  List<String> names = ['Kasim', 'Amit', 'Rahul'];

  print(names); // [Kasim, Amit, Rahul]

  // Access an element using its index.
  print(names[0]); // Kasim

  // Add an element.
  names.add('John');

  print(names); // [Kasim, Amit, Rahul, John]

  // Remove an element.
  names.remove('Amit');

  print(names); // [Kasim, Rahul, John]

  // Loop through a List.
  for (String name in names) {
    print(name);
  }

  // ==========================================================
  // EXAMPLE 2: MAP
  // ==========================================================

  Map<String, int> marks = {
    'Math': 90,
    'Science': 85,
    'English': 80,
  };

  // Access a value using its key.
  print(marks['Math']); // 90

  // Add a new key-value pair.
  marks['Computer'] = 95;

  print(marks);

  // Update an existing value.
  marks['Math'] = 98;

  print(marks['Math']); // 98

  // Remove a key-value pair.
  marks.remove('English');

  print(marks);

  // Loop through a Map.
  marks.forEach((subject, mark) {
    print('$subject: $mark');
  });

  // ==========================================================
  // EXAMPLE 3: LIST OF MAPS
  // ==========================================================

  List<Map<String, dynamic>> employees = [
    {
      'id': 1,
      'name': 'Kasim',
      'salary': 50000,
    },
    {
      'id': 2,
      'name': 'Amit',
      'salary': 60000,
    },
    {
      'id': 3,
      'name': 'Rahul',
      'salary': 70000,
    },
  ];

  // Access a particular employee.
  print(employees[0]['name']); // Kasim

  // Loop through employees.
  for (Map<String, dynamic> employee in employees) {
    print(
      'ID: ${employee['id']}, '
      'Name: ${employee['name']}, '
      'Salary: ${employee['salary']}',
    );
  }

  // ==========================================================
  // EXAMPLE 4: MAP OF LISTS
  // ==========================================================

  Map<String, List<String>> departments = {
    'Flutter': ['Kasim', 'Amit'],
    'Backend': ['Rahul', 'John'],
  };

  print(departments['Flutter']); // [Kasim, Amit]

  // Access an individual element inside a List.
  print(departments['Flutter']![0]); // Kasim
}

// ============================================================
// INTERVIEW SUMMARY
// ============================================================
//
// List:
// - Ordered collection
// - Allows duplicate elements
// - Access elements using indexes
//
// Map:
// - Stores key-value pairs
// - Keys are unique
// - Access values using keys
//
// List<Map<String, dynamic>>:
// - Useful for representing multiple records,
//   such as employees, products, or API response data.
//
// Map<String, List<String>>:
// - Useful for grouping multiple values under one key.
// ============================================================
