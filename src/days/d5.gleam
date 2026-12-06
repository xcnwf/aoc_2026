import gleam/int
import gleam/list
import gleam/option.{type Option, None, Some}
import gleam/result
import gleam/set.{type Set}
import gleam/string

type Command {
  Append(val: Int)
  Mult(val: Int)
  Div(val: Int)
  Transform(from: Int, to: Int)
  Oct
  Backspace
}

fn parse_command(input: String) -> Result(Command, Nil) {
  let content = input |> string.drop_start(1) |> string.drop_end(1)
  case content {
    "oct" -> Ok(Oct)
    "bksp" -> Ok(Backspace)
    "*" <> val -> int.parse(val) |> result.map(Mult)
    "/" <> val -> int.parse(val) |> result.map(Div)
    _ ->
      case string.length(content) {
        1 -> int.parse(content) |> result.map(Append)
        4 -> {
          let l = string.to_graphemes(content)
          let left = list.first(l) |> result.unwrap("")
          let right = list.last(l) |> result.unwrap("")
          case int.parse(left), int.parse(right) {
            Ok(from), Ok(to) -> Ok(Transform(from, to))
            _, _ -> Error(Nil)
          }
        }
        _ -> panic
      }
  }
}

fn parse_input(input: String) -> List(Command) {
  input
  |> string.trim
  |> string.split(" ")
  |> list.map(parse_command)
  |> result.all()
  |> echo
  |> result.lazy_unwrap(fn() { panic })
}

fn get_octal_repr(i: Int) -> Int {
  int.base_parse(int.to_base8(i), 10) |> result.lazy_unwrap(fn() { panic })
}

fn apply_command(state: Int, command: Command) -> Int {
  case command {
    Backspace -> state / 10
    Oct -> get_octal_repr(state)
    Append(val) -> state * 10 + val
    Mult(val) -> state * val
    Div(val) -> state / val
    Transform(from, to) ->
      state
      |> int.to_string()
      |> string.replace(int.to_string(from), int.to_string(to))
      |> int.parse()
      |> result.unwrap(0)
  }
}

fn get_command_sequence(
  commands: List(Command),
  size: Int,
  acc: List(Command),
  index: Int,
  nb: Int,
) -> List(Command) {
  case nb {
    0 -> acc |> list.reverse
    _ -> {
      let rem = index % size
      let div = index / size
      let com =
        commands
        |> list.drop(rem)
        |> list.first()
        |> result.lazy_unwrap(fn() { panic })
      get_command_sequence(commands, size, [com, ..acc], div, nb - 1)
    }
  }
}

fn get_value_for_index(
  commands: List(Command),
  size: Int,
  index: Int,
  nb: Int,
) -> Int {
  get_command_sequence(commands, size, [], index, nb)
  |> list.fold(0, apply_command)
}

pub fn part1(input: String) -> Int {
  let commands = input |> parse_input
  let size = list.length(commands)
  let max_index = size * size * size
  int.range(0, max_index, [], fn(acc, el) {
    [get_value_for_index(commands, size, el, 3), ..acc]
  })
  |> list.unique
  |> int.sum
}

fn bfs(acc: #(List(a), Set(a)), get_new: fn(a) -> List(Option(a))) -> Set(a) {
  case acc.0 {
    [] -> acc.1
    [hd, ..tl] ->
      case set.contains(acc.1, hd) {
        True -> bfs(#(tl, acc.1), get_new)
        False ->
          bfs(
            #(
              list.append(hd |> get_new |> option.values, tl),
              set.insert(acc.1, hd),
            ),
            get_new,
          )
      }
  }
}

fn apply_max(state: Int, command: Command, max: Int) -> Option(Int) {
  let res = apply_command(state, command)
  case res > 9999 {
    True -> None
    False -> Some(res)
  }
}

pub fn part2(input: String) -> Int {
  let commands = input |> parse_input
  let get_new: fn(Int) -> List(Option(Int)) = fn(x) {
    list.map(commands, apply_max(x, _, 9999))
  }
  let results = bfs(#([0], set.new()), get_new)
  results |> set.to_list |> int.sum
}
