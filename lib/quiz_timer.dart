import 'dart:async';

class QuizTimer {
  Timer? _timer;
  int startSeconds;
  final Function(int) OnTick;
  final void Function() OnTimeUp;
  QuizTimer({
    required this.OnTick,
    required this.OnTimeUp,
    this.startSeconds = 15,
  });

  void start() {
    _timer?.cancel();
    int currentSeconds = startSeconds;
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (currentSeconds == 0) {
        timer.cancel();
        OnTimeUp();
      } else {
        currentSeconds--;
        OnTick(currentSeconds);
      }
    });
  }

  void stop() {
    _timer?.cancel();
  }
}
