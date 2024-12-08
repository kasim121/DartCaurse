class SingletonLogger {
  static final SingletonLogger _instance = SingletonLogger._internal();

  SingletonLogger._internal(); // private constructor

  // Static getter to return the single instance
  static SingletonLogger get instance => _instance;

  void log(String message) {
    final time = DateTime.now().toString();
    print("time [$time] Log: $message");
  }
}
