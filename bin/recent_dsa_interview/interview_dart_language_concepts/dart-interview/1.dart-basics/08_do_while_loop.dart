/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"do-while runs the body first, then checks the condition.
So the loop always runs at least one time."
==========================================================
*/

void main() {
  int i = 1;

  // full syntax
  // do-while = BODY FIRST, then CONDITION
  // so print(i) with i=1 runs BEFORE checking i <= 5
  do {
    print(i); // runs first → prints 1 (before condition)
    i++;
  } while (i <= 5); // condition checked AFTER body

  // TRACE (what print shows each time)
  // first:  print(1) → i becomes 2 → 2 <= 5? YES
  // second: print(2) → i becomes 3 → 3 <= 5? YES
  // third:  print(3) → i becomes 4 → 4 <= 5? YES
  // fourth: print(4) → i becomes 5 → 5 <= 5? YES
  // fifth:  print(5) → i becomes 6 → 6 <= 5? NO → STOP
}
