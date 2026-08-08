/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"Without ISP in Flutter, one interface forces many gestures or methods.
Some widget does not need all, but still implements unused methods.
That creates fake empty code."
==========================================================
*/

/*
Without ISP
A CustomWidget interface is created to handle multiple gestures, but some widgets might not need all gestures.
*/

abstract class CustomWidget {
  void onTap();
  void onDoubleTap();
  void onLongPress();
}

class CustomButton implements CustomWidget {
  @override
  void onTap() {
    print("Button tapped");
  }

  @override
  void onDoubleTap() {
    // Not needed
    throw UnimplementedError("Double tap not supported");
  }

  @override
  void onLongPress() {
    print("Button long-pressed");
  }
}
