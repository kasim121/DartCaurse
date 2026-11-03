// Abstract class vs interface
// Dart has no separate `interface` keyword: every class defines an interface.
// `extends` inherits implementation; `implements` requires implementing all
// instance members and does not reuse their implementation.
abstract class Logger {
  void log(String message);
  void warning(String message) => log('WARNING: $message');
}
class ConsoleLogger implements Logger {
  @override
  void log(String message) => print(message);
  @override
  void warning(String message) => log('WARNING: $message');
}
class FileLogger extends Logger {
  @override
  void log(String message) => print('File: $message');
  // Inherits warning().
}
void main() {
  ConsoleLogger().warning('Low storage');
  FileLogger().warning('Network issue');
}
