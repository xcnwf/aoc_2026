import gleam/float
import gleam/int
import gleam/list
import gleam/pair
import gleam/result
import gleam/string

type State =
  #(String, Int, Int)

fn parse_pass(i: String) -> String {
  string.split_once(i, ": ") |> result.map(pair.second) |> result.unwrap("")
}

fn parse_length(input: String) -> Int {
  let assert Ok(i) =
    string.split_once(input, ": ")
    |> result.map(pair.second)
    |> result.try(int.parse)
  i
}

fn parse_input(input: String) -> State {
  let assert [l1, l2, l3] =
    input
    |> string.trim
    |> string.split("\n")

  #(l1 |> parse_pass, l2 |> parse_length, l3 |> parse_length)
}

fn compute_step(prefix: Int, at: Int) -> #(Int, Int) {
  //we want to compute the step which 
  let rel_pos = at - prefix
  let assert Ok(sqrt) = float.square_root(1 + 8 * { rel_pos } |> int.to_float)
  let n = { -1 + float.truncate(sqrt) } / 2 + 1
  let start = { n * { n - 1 } } / 2
  let rem = rel_pos - start
  assert rem < n
  #(n, rem)
}

fn letter_at(seed_length: Int, at: Int) -> Int {
  case at < seed_length {
    True -> at
    False -> {
      let #(step, rem) = compute_step(seed_length, at)

      // A step reverses the input, so we need to get -rem % n
      let rem = { step - 1 } - rem

      // the 'rem'th letter of step i is the (i + rem)th letter
      letter_at(seed_length, step - 1 + rem)
    }
  }
}

pub fn part1(input: String) -> String {
  let data = input |> parse_input
  int.range(data.1, data.1 + data.2, [], fn(acc, i) {
    [
      // ith letter at i-1
      letter_at(data.0 |> string.length, i - 1) |> string.slice(data.0, _, 1),
      ..acc
    ]
  })
  |> list.reverse
  |> string.join("")
}

pub fn part2(input: String) -> String {
  let data = input |> parse_input
  let data = #(data.0, data.1 + 100_000_000_000_000, data.2)
  int.range(data.1, data.1 + data.2, [], fn(acc, i) {
    [
      // ith letter at i-1
      letter_at(data.0 |> string.length, i - 1) |> string.slice(data.0, _, 1),
      ..acc
    ]
  })
  |> list.reverse
  |> string.join("")
}
