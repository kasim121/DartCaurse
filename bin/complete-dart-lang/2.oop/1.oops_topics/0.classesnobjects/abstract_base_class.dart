//====================================================
// ABSTRACT BASE CLASS
//====================================================

/*
What?
An abstract class that can only be extended.

Why?
Provides shared implementation while controlling inheritance.

How?
Use 'abstract base class'.

Use Case:
Framework APIs.
*/

abstract base class Animal {
  void eat() {
    print('Eating');
  }
}