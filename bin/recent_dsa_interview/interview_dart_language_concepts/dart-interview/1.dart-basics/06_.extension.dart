void main() {
  String s = "kasim";
  print("extension demo: ${s.capital()}");
}

extension Capital on String {
  String capital() {
    return this[0].toUpperCase() + substring(1);
  }
}
