import gleam/dict
import gleam/int
import gleam/list
import gleam/option
import gleam/result
import gleam/string

fn parse_input(input: String) -> List(Int) {
  input |> string.split("\n") |> list.map(int.parse) |> result.values
}

fn count_items(
  items: List(values),
  d: dict.Dict(values, Int),
) -> dict.Dict(values, Int) {
  case items {
    [item, ..rest] ->
      count_items(rest, dict.upsert(d, item, fn(x) { option.unwrap(x, 0) + 1 }))
    [] -> d
  }
}

pub fn part1(input: String) -> Int {
  let data = parse_input(input)
  let nb = count_items(data, dict.new())
  nb
  |> dict.to_list
  |> list.sort(fn(x, y) { int.compare(x.1, y.1) })
  |> list.reverse
  |> list.take(3)
  |> list.fold(1, fn(acc, item) { acc * item.0 })
}

pub fn part2(input: String) -> Int {
  let data = parse_input(input)
  let nb = count_items(data, dict.new())
  nb
  |> dict.to_list
  |> list.sort(fn(x, y) { int.compare(x.1, y.1) })
  |> list.take(3)
  |> list.fold(1, fn(acc, item) { acc * item.0 })
}
