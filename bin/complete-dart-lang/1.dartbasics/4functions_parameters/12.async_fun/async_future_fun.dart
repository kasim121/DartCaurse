Future<String> fetchData() async {
  await Future.delayed(Duration(seconds: 2)); // Simulate delay
  return "Data fetched!";
}

void main() async {
  print("Fetching...");
  var data = await fetchData();
  print(data);
}
