import 'dart:async';
import 'dart:isolate';

// Simulated data fetch function
Future<String> fetchDataFromUrl(String url) async {
  await Future.delayed(Duration(seconds: 2));
  return 'Data fetched from $url';
}

// Function for the isolate to run
void downloadData(List<dynamic> message) async {
  String url = message[0];
  SendPort sendPort = message[1];

  print('Downloading data from: $url');
  String result = await fetchDataFromUrl(url);

  sendPort.send(result); // Send the result back to the main isolate
}

void main() {
  // Main isolate periodic task
  Timer.periodic(Duration(seconds: 1), (timer) {
    print('Main isolate is responsive. Time: ${DateTime.now()}');
  });

  // Launch multiple independent tasks
  List<String> urls = [
    'https://api.example.com/data1',
    'https://api.example.com/data2',
    'https://api.example.com/data3',
    'https://api.example.com/data4',
  ];

  for (var url in urls) {
    ReceivePort receivePort = ReceivePort();
    Isolate.spawn(downloadData, [url, receivePort.sendPort]);

    // Listen for the result independently
    receivePort.listen((message) {
      print(message);
      receivePort.close(); // Close the port after receiving the message
    });
  }
}
