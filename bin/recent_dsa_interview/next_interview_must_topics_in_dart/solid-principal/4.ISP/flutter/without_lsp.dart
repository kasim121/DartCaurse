/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"Without ISP in Flutter, one interface forces many gestures or actions.
Some widget needs only tap, but still implements swipe/long-press methods unused.

That creates empty overrides and confusing contracts.
I explain this as interface pollution."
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
