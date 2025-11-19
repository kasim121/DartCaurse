// File: map_list_example.dart

void main() {
  List<Map<String, String>> data = [
    {"id": "1", "name": "Kasim"},
    {"id": "2", "name": "Salman"},
  ];

  print("DATA: $data\n");

  print("First Row: ${data[0]}");

  print("ID: ${data[0]["id"]}");
  print("Name: ${data[0]["name"]}");

  Map<String, String> first = data[0];
  print("First Row Again: $first");
  print("Name: ${first["name"]}");

  print("\nforEach on first row:");
  data[0].forEach((key, value) {
    print("$key → $value");
  });

  print("\nKeys: ${data[0].keys}");
  print("Values: ${data[0].values}");

  print("\nFor-in loop over first row:");
  for (var entry in data[0].entries) {
    print("${entry.key} → ${entry.value}");
  }

  print("\nUsing .first:");
  print(data.first);

  print("\nUsing elementAt(0):");
  print(data.elementAt(0));
}
