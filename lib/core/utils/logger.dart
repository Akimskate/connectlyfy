import 'package:logger/logger.dart';

class Ansi256Colors {
  static const int dimGray = 244; // for time
  static const int lightGray = 249; // for className
  static const int teal = 44; // fallback color used when no level-specific color is available
}

class SimpleLogPrinter extends LogPrinter {
  static const Map<Level, String> upperCaseLevelText = {
    Level.trace: 'TRACE',
    Level.debug: 'DEBUG',
    Level.info: 'INFO',
    Level.warning: 'WARNING',
    Level.error: 'ERROR',
    Level.fatal: 'FATAL',
  };

  /// The constructor takes in the className.
  SimpleLogPrinter(this.className);

  /// Stores the name of the calling class.
  final String className;

  @override
  List<String> log(LogEvent event) {
    AnsiColor levelColor = PrettyPrinter.defaultLevelColors[event.level] ?? const AnsiColor.fg(Ansi256Colors.teal);

    if (event.level == Level.debug) {
      levelColor = const AnsiColor.fg(118);
    }

    // Dim time using raw ANSI (gray)
    final dimTime = const AnsiColor.fg(Ansi256Colors.dimGray)(event.time.toString());
    final levelColoredLevel = levelColor(upperCaseLevelText[event.level]!);
    final dimClassName = const AnsiColor.fg(Ansi256Colors.lightGray)("$className:");
    final rest = '${event.message}';
    return ['$dimTime $levelColoredLevel $dimClassName ${levelColor(rest)}'];
  }
}

Logger getLogger(Type classNameFromType) {
  return Logger(printer: SimpleLogPrinter('$classNameFromType'));
}
