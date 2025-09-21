import features/template/jinja
import features/template/renderer
import gleam/dict.{type Dict}
import wisp.{type Request, type Response}

pub type RouteConfig {
  RouteConfig(template_name: String, context: jinja.TemplateContext)
}

pub fn setup(
  request: Request,
  routes: Dict(String, RouteConfig),
  engine: jinja.TemplateEngine,
) -> Response {
  use <- wisp.log_request(request)
  use <- wisp.serve_static(request, under: "/", from: "public/")

  case wisp.path_segments(request) {
    [] -> {
      case dict.get(routes, "/") {
        Ok(config) ->
          renderer.template_response(
            engine,
            config.template_name,
            config.context,
          )
        Error(_) ->
          case dict.get(routes, "") {
            Ok(config) ->
              renderer.template_response(
                engine,
                config.template_name,
                config.context,
              )
            Error(_) ->
              wisp.html_response("<h1>Crisp error: no routes defined</h1>", 200)
          }
      }
    }
    [path] -> {
      case dict.get(routes, path) {
        Ok(config) ->
          renderer.template_response(
            engine,
            config.template_name,
            config.context,
          )
        Error(_) -> wisp.not_found()
      }
    }
    _ -> wisp.not_found()
  }
}

pub fn route(
  template_name: String,
  context: jinja.TemplateContext,
) -> RouteConfig {
  RouteConfig(template_name: template_name, context: context)
}

pub fn simple_route(
  template_name: String,
  variables: List(#(String, String)),
) -> RouteConfig {
  let context = jinja.context_from_list(variables)
  RouteConfig(template_name: template_name, context: context)
}
