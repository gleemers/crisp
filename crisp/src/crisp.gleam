import features/json/decoder
import features/json/encoder
import features/json/utils
import features/server/router.{type RouteConfig}
import features/server/server
import features/template/jinja.{type Template, type TemplateContext}
import gleam/dict

pub type CrispRouteConfig =
  RouteConfig

pub type CrispTemplate =
  Template

pub type CrispTemplateContext =
  TemplateContext

pub fn server_start(port, routes) {
  server.start(port, routes)
}

pub fn router_route(name, context) {
  router.route(name, context)
}

pub fn router_simple_route(name, items) {
  router.simple_route(name, items)
}

pub fn jinja_new_context() {
  jinja.new_context()
}

pub fn jinja_set_variable(context, key, value) {
  jinja.set_variable(context, key, value)
}

pub fn jinja_set_list(context, key, list) {
  jinja.set_list(context, key, list)
}

pub fn cjson_parse_json_string(
  json: String,
  field: String,
) -> Result(String, String) {
  decoder.parse_json_string(json, field)
}

pub fn cjson_parse_json_float(
  json: String,
  field: String,
) -> Result(Float, String) {
  decoder.parse_json_float(json, field)
}

pub fn cjson_parse_json_int(json: String, field: String) -> Result(Int, String) {
  decoder.parse_json_int(json, field)
}

pub fn cjson_parse_json_bool(
  json: String,
  field: String,
) -> Result(Bool, String) {
  encoder.parse_json_bool(json, field)
}

pub fn cjson_encode_string(value: String) -> String {
  encoder.encode_string(value)
}

pub fn cjson_encode_int(value: Int) -> String {
  encoder.encode_int(value)
}

pub fn cjson_encode_float(value: Float) -> String {
  encoder.encode_float(value)
}

pub fn cjson_encode_bool(value: Bool) -> String {
  encoder.encode_bool(value)
}

pub fn cjson_encode_list(values: List(String)) -> String {
  encoder.encode_list(values)
}

pub fn cjson_encode_object(values: dict.Dict(String, String)) -> String {
  encoder.encode_object(values)
}

pub fn cjson_create_json_object(key: String, value: String) -> String {
  encoder.create_json_object(key, value)
}

pub fn cjson_create_json_object_from_pairs(
  pairs: List(#(String, String)),
) -> String {
  encoder.create_json_object_from_pairs(pairs)
}

pub fn cjson_extract_value_from_json(
  json: String,
  parent: String,
  key: String,
) -> String {
  utils.extract_value_from_json(json, parent, key)
}
