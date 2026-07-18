import 'dart:convert';

void main() {
  // ==========================================================
  // SOLUTION 1 : WITHOUT jsonDecode()
  // Using a Dart Map directly
  // ==========================================================

  print("========== Solution 1 : Without jsonDecode ==========\n");

  Map<String, dynamic> json = {
    "status": true,
    "message": "Success",
    "data": {
      "company": "OpenAI",
      "employees": [
        {
          "id": 1,
          "name": "John",
          "department": {"id": 101, "name": "Mobile"},
          "salary": {
            "basic": 50000,
            "hra": 10000,
            "bonus": 5000,
          },
        },
        {
          "id": 2,
          "name": "Alice",
          "department": {"id": 102, "name": "Backend"},
          "salary": {
            "basic": 60000,
            "hra": 12000,
            "bonus": 8000,
          },
        },
        {
          "id": 3,
          "name": "Bob",
          "department": {"id": 101, "name": "Mobile"},
          "salary": {
            "basic": 45000,
            "hra": 8000,
            "bonus": 3000,
          },
        },
      ],
    },
  };

  Map<String, dynamic> jsonData = json["data"];

  List<dynamic> employeeList = jsonData["employees"];

  for (var employee in employeeList) {
    String name = employee["name"];

    int totalSalary =
        employee["salary"]["basic"] +
        employee["salary"]["hra"] +
        employee["salary"]["bonus"];

    print("Name : $name");
    print("Total Salary : $totalSalary");
    print("---------------------------");
  }

  // ==========================================================
  // SOLUTION 2 : USING jsonDecode()
  // Simulates an API response
  // ==========================================================

  print("\n========== Solution 2 : Using jsonDecode ==========\n");

  String response = '''
{
  "status": true,
  "message": "Success",
  "data": {
    "company": "OpenAI",
    "employees": [
      {
        "id": 1,
        "name": "John",
        "department": {
          "id": 101,
          "name": "Mobile"
        },
        "salary": {
          "basic": 50000,
          "hra": 10000,
          "bonus": 5000
        }
      },
      {
        "id": 2,
        "name": "Alice",
        "department": {
          "id": 102,
          "name": "Backend"
        },
        "salary": {
          "basic": 60000,
          "hra": 12000,
          "bonus": 8000
        }
      },
      {
        "id": 3,
        "name": "Bob",
        "department": {
          "id": 101,
          "name": "Mobile"
        },
        "salary": {
          "basic": 45000,
          "hra": 8000,
          "bonus": 3000
        }
      }
    ]
  }
}
''';

  // Convert JSON String to Dart Map
  Map<String, dynamic> jsonResponse = jsonDecode(response);

  Map<String, dynamic> data = jsonResponse["data"];

  List<dynamic> employees = data["employees"];

  for (var employee in employees) {
    String name = employee["name"];

    int totalSalary =
        employee["salary"]["basic"] +
        employee["salary"]["hra"] +
        employee["salary"]["bonus"];

    print("Name : $name");
    print("Total Salary : $totalSalary");
    print("---------------------------");
  }
}