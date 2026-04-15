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