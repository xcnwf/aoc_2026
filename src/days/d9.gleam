import gleam/dict.{type Dict}
import gleam/float
import gleam/int
import gleam/list
import gleam/pair
import gleam/result
import gleam/set.{type Set}
import gleam/string
import lib/vec2.{type Vec2}

type Circuit {
  H
  V
  TL
  TR
  BL
  BR
}

type Direction {
  Top
  Left
  Bottom
  Right
}

fn circuits_with_dir(dir: Direction) -> Set(Circuit) {
  case dir {
    Top -> [V, TL, TR]
    Bottom -> [V, BL, BR]
    Left -> [H, TL, BL]
    Right -> [H, TR, BR]
  }
  |> set.from_list
}

fn dirs_from_circuit(cir: Circuit) -> Set(Direction) {
  case cir {
    V -> [Top, Bottom]
    H -> [Right, Left]
    TL -> [Top, Left]
    TR -> [Top, Right]
    BL -> [Bottom, Left]
    BR -> [Bottom, Right]
  }
  |> set.from_list
}

fn block_possibility(possibilities: Set(Circuit), blocked: Direction) {
  possibilities |> set.difference(circuits_with_dir(blocked))
}

fn force_possibility(possibilities: Set(Circuit), must: Direction) {
  possibilities |> set.intersection(circuits_with_dir(must))
}

type Status {
  Obstructed
  Repaired(Circuit)
  Broken(possibilities: Set(Circuit))
}

type Node {
  Node(pos: Vec2, status: Status)
}

fn parse_status(s: String) -> Status {
  case s {
    "#" -> Obstructed
    "." -> Broken([H, V, TL, TR, BL, BR] |> set.from_list)
    "-" -> Repaired(H)
    "|" -> Repaired(V)
    "F" -> Repaired(BR)
    "7" -> Repaired(BL)
    "L" -> Repaired(TR)
    "J" -> Repaired(TL)
    _ -> panic
  }
}

fn parse_line(input: String) -> List(Status) {
  input
  |> string.to_graphemes
  |> list.map(parse_status)
}

fn parse_input(input: String) -> Dict(Vec2, Node) {
  input
  |> string.split("\n")
  |> list.map(parse_line)
  |> list.index_fold(dict.new(), fn(acc, statuses, h) {
    list.index_fold(statuses, acc, fn(acc, status, w) {
      let pos = vec2.new(w, h)
      dict.insert(acc, pos, Node(pos, status))
    })
  })
}

type State =
  Dict(Vec2, Node)

fn print_time(circuit: Circuit) -> Int {
  case circuit {
    V -> 2
    H -> 3
    BR -> 5
    BL -> 7
    TR -> 11
    TL -> 13
  }
}

fn compute_score(state: State) -> Int {
  state
  |> dict.values
  |> list.filter_map(fn(node) {
    case node.status {
      Repaired(circuit) -> Ok(#(node.pos, print_time(circuit)))
      _ -> Error(Nil)
    }
  })
  |> list.map(fn(val) { val.1 * { 1 + val.0.x + val.0.y * 1000 } })
  |> int.sum
}

fn compute_final_state(state: State) -> State {
  todo
}

pub fn part1(input: String) -> String {
  input |> parse_input |> compute_final_state |> compute_score |> int.to_string
}

pub fn part2(input: String) -> Int {
  todo
}
