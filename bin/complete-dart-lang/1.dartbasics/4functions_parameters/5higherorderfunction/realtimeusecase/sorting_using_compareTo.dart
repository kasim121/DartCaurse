void main() {
  List<int> numbers = [5, 2, 9, 1, 7];

  //ascending
  numbers.sort((a, b) => a.compareTo(b));
  print(numbers);

  //deascending
  numbers.sort((a, b) => b.compareTo(a));
  print(numbers);
}
