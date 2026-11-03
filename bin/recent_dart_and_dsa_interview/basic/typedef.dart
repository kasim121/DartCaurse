// In Dart, typedef creates an alias for an existing type, 
//commonly a function type, to improve code readability 
//and reuse the type without repeatedly writing its full definition.

typedef Operation = int Function(int a, int b);
int add(int a, int b){
return a+b;
}
void main(){
var operation = add;
print(operation(10,20));
}