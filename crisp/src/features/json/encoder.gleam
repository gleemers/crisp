import gleam/dict
import gleam/dynamic/decode
import gleam/float
import gleam/int
import gleam/json
import gleam/list
import gleam/string

pub fn encode_string(value: String) -> String {
  let escaped = string.replace(value, "\"", "\\\"")
  "\"" <> escaped <> "\""
}

pub fn encode_int(value: Int) -> String {
  int.to_string(value)
}

pub fn encode_float(value: Float) -> String {
  float.to_string(value)
}

pub fn encode_bool(value: Bool) -> String {
  case value {
    True -> "true"
    False -> "false"
  }
}

pub fn encode_list(values: List(String)) -> String {
  let joined_values =
    list.fold(values, "", fn(acc, value) {
      case acc {
        "" -> value
        _ -> acc <> "," <> value
      }
    })

  "[" <> joined_values <> "]"
}

pub fn encode_object(values: dict.Dict(String, String)) -> String {
  let entries = dict.to_list(values)

  let joined_entries =
    list.fold(entries, "", fn(acc, entry) {
      let #(key, value) = entry
      let formatted_entry = encode_string(key) <> ":" <> value

      case acc {
        "" -> formatted_entry
        _ -> acc <> "," <> formatted_entry
      }
    })

  "{" <> joined_entries <> "}"
}

pub fn create_json_object(key: String, value: String) -> String {
  let values = dict.new()
  let values = dict.insert(values, key, value)
  encode_object(values)
}

pub fn create_json_object_from_pairs(pairs: List(#(String, String))) -> String {
  let values = dict.from_list(pairs)
  encode_object(values)
}

pub fn parse_json_bool(json: String, field: String) -> Result(Bool, String) {
  let json_decoder = {
    use json <- decode.field(field, decode.bool)
    decode.success(json)
  }

  let json_result =
    json
    |> json.parse(json_decoder)

  case json_result {
    Ok(value) -> Ok(value)
    Error(_) -> Error("Failed to parse boolean")
  }
}
