import gleam/bool
import gleam/float
import gleam/int
import gleam/list
import gleam/pair
import gleam/result
import gleam/string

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
  x
  |> int.to_float
  |> int.power(10, _)
  |> result.map(float.round)
  |> result.unwrap(0)
}

fn rep_int(acc: Int, a: Int, rep: Int, size_a: Int) -> Int {
  case rep {
    0 -> acc
    _ if acc < 0 -> 0
    _ -> rep_int(acc * pow_10(size_a) + a, a, rep - 1, size_a)
  }
}

fn invalid_sized_unchecked(
  start: Int,
  end: Int,
  size: Int,
  nb_chunks: Int,
) -> List(Int) {
  // let start = start |> int.clamp(pow_10(size), pow_10(size + 1) - 1)
  // let end = end |> int.clamp(pow_10(size), pow_10(size + 1) - 1)
  let chunk_size = size / nb_chunks
  let chunk_start =
    start / pow_10({ nb_chunks - 1 } * chunk_size)
    |> int.max(pow_10(chunk_size - 1))
  let chunk_end =
    end / pow_10({ nb_chunks - 1 } * chunk_size) + 1
    |> int.min(pow_10(chunk_size) - 1)

  int.range(chunk_start, chunk_end + 1, [], fn(acc, x) {
    [rep_int(0, x, nb_chunks, chunk_size), ..acc]
  })
  |> list.filter(fn(x) { { x >= start } |> bool.and(x <= end) })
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

fn part1_range(range: #(Int, Int)) -> List(Int) {
  let start = string.length(int.to_string(range.0))
  let end = string.length(int.to_string(range.1))
  int.range(start, end + 1, [], fn(acc, size) {
    [invalid_sized(range.0, range.1, size, 2), ..acc]
  })
  |> list.flatten
  |> list.sort(int.compare)
  |> list.unique
}

pub fn part1_single(input: String) -> List(Int) {
  let p = parse_input(input) |> list.first |> result.unwrap(#(0, 0))

  p |> part1_range
}

pub fn part1(input: String) -> Int {
  parse_input(input)
  |> list.map(part1_range)
  |> list.flatten
  |> int.sum
}

fn part2_range(range: #(Int, Int)) -> List(Int) {
  let start = string.length(int.to_string(range.0))
  let end = string.length(int.to_string(range.1))
  int.range(start, end + 1, [], fn(acc, size) {
    int.range(2, size + 1, acc, fn(acc, rep) {
      [invalid_sized(range.0, range.1, size, rep), ..acc]
    })
  })
  |> list.flatten
  |> list.sort(int.compare)
  |> list.unique
}

pub fn part2_single(input: String) -> List(Int) {
  assert rep_int(0, 8, 3, 1) == 888
  let p = parse_input(input) |> list.first |> result.unwrap(#(0, 0))

  p |> part2_range
}

pub fn part2(input: String) -> Int {
  parse_input(input)
  |> list.map(part2_range)
  |> list.flatten
  |> int.sum
}
