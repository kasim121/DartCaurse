/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"Singleton means only one instance of a class should exist in whole app.

I make constructor private, and expose one static instance.
Every place uses same object, not new object again and again.

Why we need it: shared services like app config, analytics helper, or some local service cache.
If multiple instances exist, state can become inconsistent.

But I also mention caution: too many singletons can make testing harder
because global state is sticky.
In modern Flutter, GetIt lazy singleton is common alternative for service lifetime.

So deep answer includes what, how, when useful, and when I should be careful."
==========================================================
*/

class AppService{
  AppService._();
  static final AppService instance = AppService._();
  void show(){
    print("hf");
  } 
}
void main(){
  AppService ob = AppService._();
  ob.show();
}