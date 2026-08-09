/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"Sealed class controls which classes are allowed to extend or implement it.

All known subtypes are in same library.
Because of that, switch can be exhaustive.
Compiler can tell me if I forgot one case.

Without sealed, anyone can create new subclass somewhere,
and my switch may miss that case and cause bugs.
With sealed, state handling becomes safer.

In Flutter apps this is very useful for result types or UI states,
like Loading, Success, Error.
I can switch all cases confidently.

So my answer covers control of hierarchy, exhaustive switch, and real state modeling use."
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