import gleam/dict
import gleam/int
import gleam/list
import gleam/option
import gleam/result
import gleam/set
import gleam/string

fn parse_input(input: String) -> List(String) {
  input |> string.trim |> string.to_graphemes
}

fn map_color(color: String) -> Int {
  case color {
    "r" -> 0
    "o" -> 1
    "y" -> 2
    "g" -> 3
    "b" -> 4
    "v" -> 5
    _ -> panic
  }
}

fn part1_rec(items: List(String), acc: Int) -> Int {
  case items {
    [] -> acc
    [fst, ..tail] -> {
      let diff = map_color(fst) - { acc % 6 }
      let next =
        acc
        + diff
        + 6
        * {
          case diff <= 0 {
            True -> 1
            False -> 0
          }
        }
      part1_rec(tail, next)
    }
  }
}

pub fn part1(input: String) -> Int {
  let data = parse_input(input)
  part1_rec(data, 0)
}

pub fn part2(input: String) -> Int {
  let data = parse_input(input)
  let min_val =
    data
    |> set.from_list
    |> set.delete("r")
    |> set.map(map_color)
    |> set.to_list
    |> list.sort(int.compare)
    |> list.first
    |> result.unwrap(6)
  6 * { list.length(data) + 0 } - { 6 - min_val }
  // + {
  //   data
  //   |> set.from_list
  //   |> set.map(map_color)
  //   |> set.map(int.subtract(_, 6))
  //   |> echo
  //   |> set.fold(0, int.add)
  // }
}
