void main(){

  // AND (&&) → both true
  bool isAdult=true;
  bool hasId=true;
  print(isAdult&&hasId); // Output:true

  // OR (||) → any true
  bool isAdmin=false;
  bool isOwner=true;
  print(isAdmin||isOwner); // Output:true

  // NOT (!) → opposite
  bool isBlocked=false;
  print(!isBlocked); // Output:true
}
