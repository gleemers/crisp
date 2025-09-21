namespace crisp_cli.Utils;

public static class PathExtensions {
    /// <summary>
    ///     Determines if the specified path is a directory
    /// </summary>
    /// <param name="path">The path to check</param>
    /// <returns>True if the path is a directory, false otherwise</returns>
    public static bool IsDirectory(this string path) {
        if(string.IsNullOrEmpty(path))
            return false;

        try {
            return Directory.Exists(path);
        } catch {
            return false;
        }
    }

    /// <summary>
    ///     Determines if the specified path is a file
    /// </summary>
    /// <param name="path">The path to check</param>
    /// <returns>True if the path is a file, false otherwise</returns>
    public static bool IsFile(this string path) {
        if(string.IsNullOrEmpty(path))
            return false;

        try {
            return File.Exists(path);
        } catch {
            return false;
        }
    }
}