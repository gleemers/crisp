namespace crisp_cli.Utils;

public static class CrispFiles {
    private const string ExampleGleamPage = """
                                            import crisp
                                            import gleam/dict

                                            pub fn run() -> dict.Dict(String, crisp.CrispRouteConfig) {
                                              let template = "$$PAGENAME"
                                              let context =
                                                crisp.jinja_new_context()
                                                |> crisp.jinja_set_variable("title", "$$PAGENAME")

                                              let route = crisp.router_route(template, context)

                                              dict.new() |> dict.insert("/$$PAGENAME", route)
                                            }

                                            """;

    public static void WritePageGleam(string pageName, string writeTo) {
        var toWrite = ExampleGleamPage.Replace("$$PAGENAME", pageName);
        
        File.WriteAllText($"{writeTo}/{pageName}.gleam", toWrite);
    }
}