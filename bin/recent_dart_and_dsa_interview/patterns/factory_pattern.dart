/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"Factory Pattern means I do not create exact class directly everywhere.
A factory method decides which concrete object to create based on condition.

Example: I ask for Pizza, factory returns CheesePizza or VegPizza.
Caller depends on abstract Pizza, not concrete classes.

Why useful: creation logic stays in one place.
When new type comes, I extend factory carefully instead of scattering if-else in UI.

I also compare with Singleton:
Factory focuses on creating different types.
Singleton focuses on one shared instance.

That comparison and real creation-logic benefit shows good design understanding."
==========================================================
*/

/*
Factory Pattern:
The Factory Pattern is used to create objects without specifying the exact class of object that will be created. 
The object creation is abstracted into a factory method or class, which decides which class to instantiate based on certain conditions.


Both patterns abstract object creation, but the Factory is about creating different types of objects based on conditions, 
while the Singleton ensures only one instance of an object exists.
*/

// Abstract class for Pizza
abstract class Pizza {
  String getName();
  void prepare();
  void bake();
  void cut();
  void box();
}

// Concrete class for Cheese Pizza
class CheesePizza implements Pizza {
  @override
  String getName() => 'Cheese Pizza';

  @override
  void prepare() {
    print('Preparing Cheese Pizza');
  }

  @override
  void bake() {
    print('Baking Cheese Pizza');
  }

  @override
  void cut() {
    print('Cutting Cheese Pizza');
  }

  @override
  void box() {
    print('Boxing Cheese Pizza');
  }
}

// Concrete class for Veggie Pizza
class VeggiePizza implements Pizza {
  @override
  String getName() => 'Veggie Pizza';

  @override
  void prepare() {
    print('Preparing Veggie Pizza');
  }

  @override
  void bake() {
    print('Baking Veggie Pizza');
  }

  @override
  void cut() {
    print('Cutting Veggie Pizza');
  }

  @override
  void box() {
    print('Boxing Veggie Pizza');
  }
}

// Concrete class for Pepperoni Pizza
class PepperoniPizza implements Pizza {
  @override
  String getName() => 'Pepperoni Pizza';

  @override
  void prepare() {
    print('Preparing Pepperoni Pizza');
  }

  @override
  void bake() {
    print('Baking Pepperoni Pizza');
  }

  @override
  void cut() {
    print('Cutting Pepperoni Pizza');
  }

  @override
  void box() {
    print('Boxing Pepperoni Pizza');
  }
}

// Factory class to create pizzas
class PizzaFactory {
  // Factory method to return a pizza object based on the type
  static Pizza createPizza(String type) {
    if (type == 'cheese') {
      return CheesePizza();
    } else if (type == 'veggie') {
      return VeggiePizza();
    } else if (type == 'pepperoni') {
      return PepperoniPizza();
    } else {
      throw Exception('Invalid pizza type');
    }
  }
}

void main() {
  // Client code to order a pizza
  Pizza pizza1 = PizzaFactory.createPizza('cheese');
  pizza1.prepare();
  pizza1.bake();
  pizza1.cut();
  pizza1.box();

  print('---');

  Pizza pizza2 = PizzaFactory.createPizza('veggie');
  pizza2.prepare();
  pizza2.bake();
  pizza2.cut();
  pizza2.box();

  print('---');

  Pizza pizza3 = PizzaFactory.createPizza('pepperoni');
  pizza3.prepare();
  pizza3.bake();
  pizza3.cut();
  pizza3.box();
}
