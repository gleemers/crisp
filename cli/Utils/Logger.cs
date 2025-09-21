namespace crisp_cli.Utils;

public enum LogLevel {
    Info,
    Debug,
    Warn,
    Error
}

public static class Logger {
    private static void Log(string msg, ConsoleColor color) {
        Console.ForegroundColor = color;
        Console.WriteLine(msg);
        Console.ResetColor();
    }

    private static void Log(string msg, Exception ex, ConsoleColor color) {
        Console.ForegroundColor = color;
        Console.WriteLine(msg);
        Console.WriteLine(ex.ToString());
        Console.ResetColor();
    }

    private static string FormatLog(string msg, LogLevel level) {
        var paddedLevel = level.ToString().PadRight(5);
        return $"{paddedLevel} - {msg}";
    }

    private static ConsoleColor GetLogColor(LogLevel level) {
        return level switch {
            LogLevel.Info => ConsoleColor.Magenta,
            LogLevel.Debug => ConsoleColor.Blue,
            LogLevel.Warn => ConsoleColor.Yellow,
            LogLevel.Error => ConsoleColor.Red,
            _ => ConsoleColor.White
        };
    }

    public static void Info(string msg) {
        Log(FormatLog(msg, LogLevel.Info), GetLogColor(LogLevel.Info));
    }

    public static void Debug(string msg) {
        Log(FormatLog(msg, LogLevel.Debug), GetLogColor(LogLevel.Debug));
    }

    public static void Warn(string msg) {
        Log(FormatLog(msg, LogLevel.Warn), GetLogColor(LogLevel.Warn));
    }

    public static void Error(string msg) {
        Log(FormatLog(msg, LogLevel.Error), GetLogColor(LogLevel.Error));
    }

    public static void Error(string msg, Exception ex) {
        Log(FormatLog(msg, LogLevel.Error), ex, GetLogColor(LogLevel.Error));
    }
}