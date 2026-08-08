/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"Sealed class controls which classes can extend it.
All subtypes are known in the same library.
Then switch can check all cases completely.
This makes state handling safer."
==========================================================
*/

// A sealed class is a class that controls which classes
// are allowed to extend it.

// ======================================================
// WITHOUT sealed
// ======================================================

class Animal {
}

class Dog extends Animal {
}

class Cat extends Animal {
}

// Anyone can create another class and extend Animal.
class Cow extends Animal {
}


// ======================================================
// WITH sealed
// ======================================================

sealed class Result {
}

class Success extends Result {
}

class Error extends Result {
}

class Loading extends Result {
}

// Result is sealed, so the Result hierarchy is closed.
// You cannot extend Result from an unrelated library/file.