import 'dart:isolate';

void main() async {
  await for (final msg in getMessges().take(10)) {
    print(msg);
  }
}

//one way wrapper to call Isolate instance
// Stream<String> getMessges() {
//   final rp = ReceivePort();
//   return Isolate.spawn(_getMessage, rp.sendPort)
//       .asStream()
//       .asyncExpand((event) => rp)
//       .takeWhile((element) => element is String)
//       .cast();
// }

//another way to writing the same
Stream<String> getMessges() async* {
  final rp = ReceivePort();
  await Isolate.spawn(_getMessage, rp.sendPort);
  await for (final msg
      in rp.takeWhile((element) => element is String).cast<String>()) {
    yield msg;
  }
}

//Recived SendPort as input
void _getMessage(SendPort sp) async {
  //produce Stream
  await for (final now in Stream.periodic(
    const Duration(milliseconds: 200),
    (_) => DateTime.now().toIso8601String(),
  )) {
    sp.send(now);
  }
}
