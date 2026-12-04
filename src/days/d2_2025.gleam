import gleam/dict
import gleam/float
import gleam/function
import gleam/int
import gleam/list
import gleam/option
import gleam/order
import gleam/pair
import gleam/result
import gleam/set
import gleam/string
import utils.{bimap}

fn get_int(s: String) -> Int {
  s |> int.parse |> result.unwrap(0)
}

fn parse_input(input: String) -> List(#(Int, Int)) {
  input
  |> string.trim
  |> string.split(",")
  |> list.map(string.split_once(_, "-"))
  |> result.all
  |> result.lazy_unwrap(fn() { panic })
  |> list.map(pair.map_first(_, get_int))
  |> list.map(pair.map_second(_, get_int))
}

fn pow_10(x: Int) -> Int {
  x |> int.power(10.0) |> result.map(float.round) |> result.unwrap(0)
}

fn repint(a: Int, rep: Int, size_a: Int) -> Int {
  case rep {
    0 -> a
    _ if a < 0 -> 0
    _ -> repint(a * pow_10(size_a) + a, rep - 1, size_a)
  }
}

fn invalid_sized_unchecked(
  start: Int,
  end: Int,
  size: Int,
  rep: Int,
) -> List(Int) {
  // let start = start |> int.clamp(pow_10(size), pow_10(size + 1) - 1)
  // let end = end |> int.clamp(pow_10(size), pow_10(size + 1) - 1)
  let pow_fac = int.divide(size, rep) |> result.unwrap(0)
  let start = pow_10(pow_fac)
  let end = int.divide(end, pow_10(pow_fac)) |> result.unwrap(0)

  int.range(start, end + 1, [], fn(acc, x) { [repint(x, rep, pow_fac), ..acc] })
}

fn invalid_sized(start: Int, end: Int, size: Int, rep: Int) -> List(Int) {
  case int.remainder(size, rep) {
    Ok(0) -> {
      invalid_sized_unchecked(start, end, size, rep)
    }
    _ -> {
      []
    }
  }
}

pub fn part1_invalid(input: String) -> List(Int) {
  let p = parse_input(input) |> list.first |> result.unwrap(#(0, 0))
  let start = string.length(int.to_string(p.0))
  let end = string.length(int.to_string(p.1))

  int.range(start, end + 1, [], fn(acc, size) {
    [invalid_sized(p.0, p.1, size, 2), ..acc]
  })
  |> list.flatten
}

pub fn part1(input: String) -> Int {
  todo
}

pub fn part2(input: String) -> Int {
  todo
}
