class CustomDuration {
  final int _milliseconds;

  CustomDuration._(this._milliseconds) {
    if (_milliseconds < 0) {
      throw Exception('It $_milliseconds must be positive.');
    }
  }

  // I use name consstructor to constructs a duration from hour/min/second
  CustomDuration.fromHour(int hour) : this._(hour * 60 * 60 * 1000);
  CustomDuration.fromMinutes(int minutes) : this._(minutes * 60 * 1000);
  CustomDuration.fromSecond(int second) : this._(second * 1000);

  int get milliseconds => _milliseconds;

  // Overloaded Operators
  bool operator >(CustomDuration Other) {
    return _milliseconds > Other._milliseconds;
  }

  CustomDuration operator +(CustomDuration Other) {
    return CustomDuration._(_milliseconds + Other._milliseconds);
  }

  CustomDuration operator -(CustomDuration Other) {
    return CustomDuration._(_milliseconds - Other._milliseconds);
  }

  String toString() {
    return '$_milliseconds ms';
  }
}

void main() {
  CustomDuration duration1 = CustomDuration.fromHour(4);
  CustomDuration duration2 = CustomDuration.fromMinutes(30);
  CustomDuration duration3 = CustomDuration.fromSecond(1000);

  print('Duration1 : ${duration1._milliseconds}');
  print('Duration2 : ${duration2._milliseconds} ms');
  print('Duration1 : ${duration3._milliseconds} ms');

  //boolean operator test
  print('Duration1 > Duration2 : ${duration1 > duration2}');
  print('Duration3 > Duration2 : ${duration3 > duration2}');

  // + test
  CustomDuration sum = duration1 + duration2 + duration3;
  print('Sum duration : $sum');

  // - test
  CustomDuration subtract = duration1 - duration2 - duration3;
  print('Subtract duration : $subtract');
}
