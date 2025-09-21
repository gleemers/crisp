using System.Diagnostics;
using crisp_cli.Command;
using crisp_cli.Utils;

namespace crisp_cli;

internal static class Program {
    public static void Main(string[] args) {
        if(args.Length < 1) {
            Logger.Error("Usage: crisp <command> [subcommand] [args...]");
            return;
        }

        var command = args[0];
        var subcommand = args.Length > 1 ? args[1] : null;
        var rest = args.Length > 2 ? args[2..] : [];

        switch(command) {
            case "scaffold":
                HandleScaffold(subcommand, rest);
                break;

            case "new":
                HandleNew(subcommand);
                break;

            default:
                Logger.Error($"Unknown command: {command}");
                break;
        }
    }

    private static void HandleNew(string? name) {
        if(string.IsNullOrEmpty(name)) {
            Logger.Error("Usage: crisp new <name>");
            return;
        }

        Logger.Info($"Initializing new project: {name}");

        if(!name.IsDirectory())
            Directory.CreateDirectory(name);

        ProjectInit.ExtractTemplate(name);

        Logger.Info("Done. Next steps:");
        Logger.Info($"   - cd {name}");
        Logger.Info("   - bin/serve.[sh/cmd]");
    }

    private static void HandleScaffold(string? subcommand, string[] args) {
        if(string.IsNullOrEmpty(subcommand)) {
            Logger.Error("Usage: crisp scaffold <subcommand> [args...]");
            return;
        }

        switch(subcommand) {
            case "page":
                if(args.Length < 1) {
                    Logger.Error("Usage: program scaffold page <pagename>");
                    return;
                }

                var pageName = args[0];
                Logger.Info($"Creating page: {pageName}");

                File.Create($"templates/{pageName}.html");
                CrispFiles.WritePageGleam(pageName, "src/pages");

                Logger.Info($"Done. Now add `|> dict.merge({pageName}.run())` to your routes!");
                Logger.Info($"Don't forget to import `import pages/{pageName}`!");

                break;

            default:
                Logger.Error($"Unknown scaffold subcommand: {subcommand}");
                break;
        }
    }
}