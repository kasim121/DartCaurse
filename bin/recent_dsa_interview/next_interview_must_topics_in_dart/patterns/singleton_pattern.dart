/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"Singleton means only one object exists in the whole app.
I make constructor private and give one static instance.
Useful for shared services like AppService or database helper."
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