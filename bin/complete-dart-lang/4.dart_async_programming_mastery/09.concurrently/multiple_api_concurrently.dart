import 'dart:async';

Future<void> fetchData() async {
  try {
    // Simulating API calls
    Future<String> fetchUserData =
        Future.delayed(Duration(seconds: 2), () => 'User Data');
    Future<String> fetchOrderData =
        Future.delayed(Duration(seconds: 3), () => 'Order Data');
    Future<String> fetchProductData =
        Future.delayed(Duration(seconds: 1), () => 'Product Data');

    // Run all the futures concurrently
    List<String> results = await Future.wait([
      fetchUserData,
      fetchOrderData,
      fetchProductData,
    ]);

    print('Results:');
    for (var result in results) {
      print(result);
    }
  } catch (e) {
    print('Error: $e');
  }
}

void main() async {
  print('Fetching data...');
  await fetchData();
  print('All data fetched!');
}
