using System.Reflection;

namespace crisp_cli.Command;

internal static class ProjectInit {
    public static void ExtractTemplate(string targetDir) {
        var asm = Assembly.GetExecutingAssembly();
        var resources = asm.GetManifestResourceNames();

        foreach(var res in resources) {
            if(!res.Contains("scaffolding"))
                continue;

            using var stream = asm.GetManifestResourceStream(res);
            if(stream is null)
                continue;

            var relativePath = res[(res.IndexOf("scaffolding", StringComparison.Ordinal) + "scaffolding".Length + 1)..];
            var parts = relativePath.Split('.');
            var fileName = parts[^1];
            var fileBase = parts[^2];
            var dirPath = Path.Combine(parts[..^2]);
            var filePath = fileBase + "." + fileName;
            var outPath = Path.Combine(targetDir, dirPath, filePath);

            Directory.CreateDirectory(Path.GetDirectoryName(outPath)!);

            using var fs = new FileStream(outPath, FileMode.Create, FileAccess.Write);
            stream.CopyTo(fs);
        }
    }
}