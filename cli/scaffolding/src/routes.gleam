import gleam/dict
import pages/home

pub fn configure() {
  dict.new()
  |> dict.merge(home.run())
}
