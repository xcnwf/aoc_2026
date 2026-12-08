import gleam/dict.{type Dict}
import gleam/int
import gleam/list
import gleam/result
import gleam/string

type Vec2 {
  Vec2(x: Int, y: Int)
}

fn to_string(v: Vec2) -> String {
  [v.x, v.y] |> list.map(int.to_string) |> string.join(",")
}

fn add(a: Vec2, b: Vec2) -> Vec2 {
  Vec2(a.x + b.x, a.y + b.y)
}

fn between(a: Vec2, b: Vec2) -> Vec2 {
  Vec2({ a.x + b.x } / 2, { a.y + b.y } / 2)
}

type NodePosition {
  Exact(pos: Vec2)
  Rel(other: String, delta: Vec2)
  Between(a: String, b: String)
}

type SymNode {
  SymNode(id: String, position: NodePosition)
}

type State =
  Dict(String, SymNode)

type Poses =
  Dict(String, Vec2)

fn parse_pos(input: String) -> Vec2 {
  let assert Ok(#(a, b)) = input |> string.split_once(",")
  case int.parse(a), int.parse(b) {
    Ok(x), Ok(y) -> Vec2(x, y)
    _, _ -> Vec2(0, 0)
  }
}

fn parse_line(input: String) -> SymNode {
  let assert [id, _is, ..tl] = string.split(input, " ")
  let position = case tl {
    ["at", pos] -> Exact(pos |> parse_pos)
    ["between", a, "and", b] -> Between(a, b)
    [pos, "from", other] -> Rel(other, pos |> parse_pos)
    _ -> {
      input |> echo
      panic
    }
  }
  SymNode(id, position)
}

fn parse_input(input: String) -> State {
  input
  |> string.trim
  |> string.split("\n")
  |> list.map(parse_line)
  |> list.map(fn(node) { #(node.id, node) })
  |> dict.from_list
}

fn resolve_rec(what: List(String), state: State, poses: Poses) -> Poses {
  case what {
    [] -> poses
    [hd, ..tl] -> {
      case dict.get(state, hd) {
        //shortcut if it cannot be constructed
        Error(_) -> poses
        Ok(node) ->
          case dict.get(poses, hd), node.position {
            Ok(_pos), _ -> resolve_rec(tl, state, poses)
            _, Exact(pos) -> resolve_rec(tl, state, dict.insert(poses, hd, pos))
            _, Rel(other, delta) ->
              case dict.get(poses, other) {
                Ok(pos) ->
                  resolve_rec(
                    what,
                    dict.insert(state, hd, SymNode(hd, Exact(add(pos, delta)))),
                    poses,
                  )
                _ -> {
                  resolve_rec([other, hd, ..tl], state, poses)
                }
              }
            _, Between(a, b) ->
              case dict.get(poses, a), dict.get(poses, b) {
                Ok(pa), Ok(pb) ->
                  resolve_rec(
                    what,
                    dict.insert(state, hd, SymNode(hd, Exact(between(pa, pb)))),
                    poses,
                  )
                _, _ -> {
                  resolve_rec([a, b, hd, ..tl], state, poses)
                }
              }
          }
      }
    }
  }
}

pub fn part1(input: String) -> String {
  resolve_rec(["SHOVEL"], parse_input(input), dict.new())
  |> dict.get("SHOVEL")
  |> result.unwrap(Vec2(0, 0))
  |> to_string
}

fn resolve_all(state: State, poses: Poses) -> Poses {
  state
  |> dict.keys()
  |> list.fold(poses, fn(poses, node_id) {
    resolve_rec([node_id], state, poses)
  })
}

pub fn part2(input: String) -> String {
  let state = parse_input(input)
  let poses = resolve_all(state, dict.new())
  echo dict.size(poses)
  let _ = echo dict.get(poses, "X")
  todo
}
