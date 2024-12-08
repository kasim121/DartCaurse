void main() {
  String? name = null;

// If 'name' is null, provide a default value
  String displayName = name ?? 'Guest';
  print("displayName ========-$displayName"); // Output: Guest

  name = 'John';
  displayName = name ?? 'Guest';
  print("==============displayName ========-$displayName");
}
