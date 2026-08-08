/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"With ISP in Flutter, I make small interfaces.
Widget implements only required actions.
Code stays simple and each class depends only on what it uses."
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