import features/template/jinja.{IoError, RegexError}
import wisp.{type Response}

pub fn template_response(
  engine: jinja.TemplateEngine,
  template_name: String,
  context: jinja.TemplateContext,
) -> Response {
  case jinja.render_template(engine, template_name, context) {
    Ok(#(_, content)) ->
      wisp.ok()
      |> wisp.set_header("content-type", "text/html")
      |> wisp.string_body(content)

    Error(IoError(msg)) -> {
      let error_html = "<h1>Template Error</h1><p>IO Error: " <> msg <> "</p>"
      wisp.internal_server_error()
      |> wisp.set_header("content-type", "text/html")
      |> wisp.string_body(error_html)
    }

    Error(RegexError(msg)) -> {
      let error_html =
        "<h1>Template Error</h1><p>Regex Error: " <> msg <> "</p>"
      wisp.internal_server_error()
      |> wisp.set_header("content-type", "text/html")
      |> wisp.string_body(error_html)
    }
  }
}
