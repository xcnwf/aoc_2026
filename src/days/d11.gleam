import gleam/bool
import gleam/dict.{type Dict}
import gleam/int
import gleam/list
import gleam/option.{type Option, None, Some}
import gleam/pair
import gleam/result
import gleam/string

type Operand {
  Acc
  Num(Int)
}

type Operator {
  Add(Operand, Operand)
  Sub(Operand, Operand)
}

type Condition {
  Greater(Operand, Operand)
  Smaller(Operand, Operand)
}

fn parse_operand(i: String) -> Operand {
  case i {
    "acc" -> Acc
    _ -> i |> int.parse |> result.unwrap(0) |> Num
  }
}

fn parse_operator(i: String) -> fn(Operand, Operand) -> Operator {
  case i {
    "+" -> Add
    "-" -> Sub
    _ -> panic
  }
}

fn parse_condition(i: List(String)) -> Condition {
  let assert [op1, symbol, op2] = i
  let f = case symbol {
    ">" -> Greater
    "<" -> Smaller
    _ -> panic
  }
  f(op1 |> parse_operand, op2 |> parse_operand)
}

type Instruction =
  #(Operator, Option(Condition))

fn parse_line(i: String) -> Instruction {
  let assert ["acc", "=", op1, f, op2, ..tl] = string.split(i, " ")
  let operator = parse_operator(f)
  let condition = case tl {
    [] -> None
    ["if", ..tl] -> Some(parse_condition(tl))
    _ -> panic
  }
  #(operator(op1 |> parse_operand, op2 |> parse_operand), condition)
}

fn parse_input(input: String) -> List(Instruction) {
  input
  |> string.trim
  |> string.split("\n")
  |> list.map(parse_line)
}

fn get_operand_value(state: Int, operand: Operand) -> Int {
  case operand {
    Num(i) -> i
    Acc -> state
  }
}

fn apply_operation(acc: Int, operation: Operator) -> Int {
  case operation {
    Add(op1, op2) -> get_operand_value(acc, op1) + get_operand_value(acc, op2)
    Sub(op1, op2) -> get_operand_value(acc, op1) - get_operand_value(acc, op2)
  }
}

fn apply_condition(acc: Int, cond: Condition) -> Bool {
  case cond {
    Greater(op1, op2) ->
      get_operand_value(acc, op1) > get_operand_value(acc, op2)
    Smaller(op1, op2) ->
      get_operand_value(acc, op1) < get_operand_value(acc, op2)
  }
}

fn apply_instruction(acc: Int, instruction: Instruction) -> Int {
  //   echo instruction
  let expression = case instruction.1 {
    None -> Some(instruction.0)
    Some(cond) ->
      case apply_condition(acc, cond) {
        True -> Some(instruction.0)
        False -> None
      }
  }
  expression
  |> option.map(apply_operation(acc, _))
  |> option.unwrap(acc)
  |> echo
}

pub fn part1(input: String) -> String {
  input |> parse_input |> list.fold(2026, apply_instruction) |> int.to_string
}

pub fn part2(input: String) -> String {
  todo
}
