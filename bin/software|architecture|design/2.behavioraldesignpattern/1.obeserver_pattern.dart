class Subject {
  List<Observer> _observers = [];

  void attach(Observer observer) {
    _observers.add(observer);
  }

  void notify() {
    for (var observer in _observers) {
      observer.update();
    }
  }
}

abstract class Observer {
  void update();
}

class ConcreteObserver implements Observer {
  @override
  void update() {
    print("Observer updated!");
  }
}

void main() {
  Subject subject = Subject();
  Observer observer = ConcreteObserver();
  subject.attach(observer);

  subject.notify();
}
