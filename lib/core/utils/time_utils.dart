/// Utility class for time-related operations
class TimeUtils {
  TimeUtils._();

  /// Formats seconds into HH:MM:SS display format
  static String formatDuration(int totalSeconds) {
    final hours = totalSeconds ~/ 3600;
    final minutes = (totalSeconds % 3600) ~/ 60;
    final seconds = totalSeconds % 60;

    final buffer = StringBuffer();

    if (hours > 0) {
      buffer.write(hours.toString().padLeft(2, '0'));
      buffer.write(':');
    }

    buffer.write(minutes.toString().padLeft(2, '0'));
    buffer.write(':');
    buffer.write(seconds.toString().padLeft(2, '0'));

    return buffer.toString();
  }

  /// Converts hours and minutes to total seconds
  static int toTotalSeconds(int hours, int minutes) {
    return (hours * 3600) + (minutes * 60);
  }

  /// Validates time input
  static bool isValidTime(int hours, int minutes) {
    return hours >= 0 && minutes >= 0 && (hours > 0 || minutes > 0);
  }
}
