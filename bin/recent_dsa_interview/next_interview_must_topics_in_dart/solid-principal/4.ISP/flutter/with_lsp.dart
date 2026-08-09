/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"With ISP in Flutter, interfaces stay small and specific.
Widget or class depends only on actions it truly uses.

Code becomes cleaner and easier to maintain.
I connect this to real UI/listener design, not only theory."
==========================================================
*/

abstract class Tappable {
  void onTap();
}

abstract class DoubleTappable {
  void onDoubleTap();
}

abstract class LongPressable {
  void onLongPress();
}

class CustomButton implements Tappable, LongPressable {
  @override
  void onTap() {
    print("Button tapped");
  }

  @override
  void onLongPress() {
    print("Button long-pressed");
  }
}

void main() {
  CustomButton button = CustomButton();
  button.onTap();
  button.onLongPress();
}
/*
Benefits of Applying ISP in Flutter
Focused Design: Widgets implement only the functionalities they need.
Ease of Maintenance: Smaller interfaces are easier to understand and modify.
Reusability: Specific interfaces can be reused across different widgets without unnecessary dependencies.
By following ISP, we ensure that our Flutter widgets are modular, maintainable, and free from redundant code.
*/