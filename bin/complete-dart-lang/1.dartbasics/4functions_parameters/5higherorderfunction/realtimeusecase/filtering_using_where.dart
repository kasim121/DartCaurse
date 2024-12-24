void main() {
  List<int> data = [12, 3, 4, 5, 6, 7, 8, 9, 45, 6, 5, 4, 6];
  var filtered = data.where((element) => element < 5);
  print(data);
  print(filtered.toList());
}
