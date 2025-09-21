import crisp
import gleam/dict

pub fn run() -> dict.Dict(String, crisp.CrispRouteConfig) {
  let template = "home"
  let context =
    crisp.jinja_new_context()
    |> crisp.jinja_set_variable("title", "Crisp")
    |> crisp.jinja_set_variable(
      "subtitle",
      "This is a simple Crisp project, to get started, try editing <code>templates/home.html</code>",
    )
    |> crisp.jinja_set_list("features", [
      "Fast rendering",
      "Gleam based",
      "Performant",
      "Low learning curve",
      "Effecient to write",
    ])
  let route = crisp.router_route(template, context)

  dict.new() |> dict.insert("/", route)
}
