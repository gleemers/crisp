import crisp
import routes

pub fn main() {
  let app_router = routes.configure()

  crisp.server_start(9595, app_router)
}
