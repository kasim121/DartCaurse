import 'dart:async';

void main() {
  int seconds = 0;
  // int minutes =0;
  // int hours =  0;
  // int months = 0;
  // int years = 0;
  Timer.periodic(Duration(seconds: 1), (timer) {
    if (seconds < 60) {
      print('seconds: $seconds');
      seconds++;
    } else {
      timer.cancel();
    }
  });
/*
  //==============================================
  Timer.periodic(Duration(minutes: 1), (Timer timer) {
    if (seconds < 60) {
      print('Second: $minutes');
      minutes++;
    } else {
      timer.cancel(); // Stops the timer after 60 seconds
    }
  });
  //===============================================
  Timer.periodic(Duration(hours: 1), (Timer timer) {
    if (hours < 24) {
      print('Second: $minutes');
      hours++;
    } else {
      timer.cancel(); // Stops the timer after 60 seconds
    }
  });
  //==================================================
  Timer.periodic(Duration(days: 30), (Timer timer) {
    if (months < 12) {
      print('Second: $minutes');
      months++;
    } else {
      timer.cancel(); // Stops the timer after 60 seconds
    }
  });
  //=================================================
    Timer.periodic(Duration(days: 365), (Timer timer) {
    if (years < 5) {
      print('Second: $minutes');
      months++;
    } else {
      timer.cancel(); // Stops the timer after 60 seconds
    }
  });

*/
}
