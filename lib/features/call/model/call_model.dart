class CallModel {
  final String name;
  final int lastCallDay;
  final int lastCallMonth;
  final int countCalls;
  final bool answered;
  final String avatar;
  final String time;

  const CallModel({
    required this.name,
    required this.lastCallDay,
    required this.lastCallMonth,
    required this.countCalls,
    required this.answered,
    required this.avatar,
    required this.time,
  });
}
