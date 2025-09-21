import features/server/router
import features/template/jinja
import gleam/dict.{type Dict}
import gleam/erlang/process
import mist
import wisp
import wisp/wisp_mist

pub fn start(port: Int, routes: Dict(String, router.RouteConfig)) -> Nil {
  wisp.configure_logger()
  let secret_key_base = wisp.random_string(64)
  let template_engine = jinja.new_engine("templates")

  let handler = fn(request) { router.setup(request, routes, template_engine) }

  let assert Ok(_) =
    wisp_mist.handler(handler, secret_key_base)
    |> mist.new
    |> mist.port(port)
    |> mist.start

  process.sleep_forever()
}
