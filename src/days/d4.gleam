import gleam/function
import gleam/int
import gleam/list
import gleam/option.{type Option, None, Some, all}
import gleam/result
import gleam/string

type Instruction {
  Any
  Instruction(String)
}

fn parse_instruction(char: String) -> Instruction {
  case char {
    "?" -> Any
    _ -> Instruction(char)
  }
}

fn and_instr(a: Instruction, b: Instruction) -> Option(Instruction) {
  case a, b {
    Any, _ -> Some(b)
    _, Any -> Some(a)
    Instruction(x), Instruction(y) if x == y -> Some(a)
    _, _ -> None
  }
}

fn eq_instr(a: Instruction, b: Instruction) -> Bool {
  case a, b {
    Any, _ -> True
    _, Any -> True
    Instruction(x), Instruction(y) -> x == y
  }
}

fn merge(
  a: List(Instruction),
  b: List(Instruction),
) -> Option(List(Instruction)) {
  list.map2(a, b, and_instr)
  |> option.all()
  // |> option.to_result(Nil)
}

fn pad(l: List(Instruction), n: Int) -> List(Instruction) {
  case n - list.length(l) {
    x if x <= 0 -> l
    x -> {
      list.append(l, list.repeat(Any, x))
    }
  }
}

fn is_correct_length(
  input: List(Instruction),
  size: Int,
) -> Option(List(Instruction)) {
  list.sized_chunk(input, size)
  |> list.map(pad(_, size))
  |> list.try_fold(pad([], size), fn(acc, x) {
    merge(acc, x) |> option.to_result(Nil)
  })
  |> option.from_result
}

fn find_length(input: List(Instruction), size: Int) -> List(Instruction) {
  case size == list.length(input) {
    True -> input
    _ -> {
      case is_correct_length(input, size) {
        None -> find_length(input, size + 1)
        Some(res) -> res
      }
    }
  }
}

fn parse_input(input: String) -> List(List(Instruction)) {
  input
  |> string.trim
  |> string.split("\n")
  |> list.map(fn(x) { string.to_graphemes(x) |> list.map(parse_instruction) })
}

pub fn part1(input: String) -> Int {
  let data = parse_input(input)
  data
  |> list.map(fn(x) { find_length(x, 1) |> list.length })
  |> int.sum
}

pub fn part2(input: String) -> Int {
  input |> string.replace("\n", "") |> part1()
}
