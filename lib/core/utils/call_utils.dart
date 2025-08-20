class CallUtils {
  static const List<String> _months = [
    "Enero", "Febrero", "Marzo", "Abril", "Mayo", "Junio",
    "Julio", "Agosto", "Septiembre", "Octubre", "Noviembre", "Diciembre",
  ];

  static String formatCallDate(int lastCallDay, int lastCallMonth, String time) {
    final now = DateTime.now();
    String dayText;
    String monthText = _months[lastCallMonth];

    if (now.day == lastCallDay) {
      dayText = "Today";
      monthText = "";
    } else if (now.day - 1 == lastCallDay) {
      dayText = "Yesterday";
      monthText = "";
    } else {
      dayText = "$lastCallDay of";
    }

    final int hour = int.parse(time.substring(0, 2));
    final String amPm = hour >= 12 ? "p.m." : "a.m.";

    return "$dayText $monthText $time $amPm".trim();
  }
}
