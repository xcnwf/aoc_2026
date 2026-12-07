import gleam/bool
import gleam/dict.{type Dict}
import gleam/int
import gleam/list
import gleam/pair
import gleam/result
import gleam/string

import simplifile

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
  echo dict.get(poses, "X")
  //assert state |> dict.drop(poses |> dict.keys) |> dict.is_empty

  let file = "./lulz.svg"
  let _ =
    simplifile.write(
      file,
      "<svg width=\"10000\" height=\"10000\" viewBox=\"10000 10000 10000 10000\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\"><g>",
    )
  let _ =
    poses
    |> dict.values()
    |> list.map(fn(v) {
      "<circle cx=\""
      <> int.to_string(v.x)
      <> "\" cy=\""
      <> int.to_string(v.y)
      <> "\" r=\"5\" fill=\"black\" />"
    })
    |> string.join("\n")
    |> simplifile.append(file, _)
    |> result.map_error(fn(err) { echo err })

  let _ =
    state
    |> dict.take(dict.keys(poses))
    |> dict.values
    |> list.filter_map(fn(n) {
      case n.position {
        Between(a, b) ->
          Ok(#(
            dict.get(poses, a) |> result.unwrap(Vec2(0, 0)),
            dict.get(poses, b) |> result.unwrap(Vec2(0, 0)),
          ))
        _ -> Error(Nil)
      }
    })
    |> echo
    |> list.map(fn(v) {
      "<line x1=\""
      <> int.to_string(v.0.x)
      <> "\" y1=\""
      <> int.to_string(v.0.y)
      <> "\" x2=\""
      <> int.to_string(v.1.x)
      <> "\" y2=\""
      <> int.to_string(v.1.y)
      <> "\" stroke-width=\"3\" stroke=\"black\" />"
    })
    |> string.join("\n")
    |> simplifile.append(file, _)
    |> result.map_error(fn(err) { echo err })

  let _ =
    state
    |> dict.take(dict.keys(poses))
    |> dict.values
    |> list.filter_map(fn(n) {
      case n.position {
        Rel(other, _delta) ->
          Ok(#(
            dict.get(poses, other) |> result.unwrap(Vec2(0, 0)),
            dict.get(poses, n.id) |> result.unwrap(Vec2(0, 0)),
          ))
        _ -> Error(Nil)
      }
    })
    |> echo
    |> list.map(fn(v) {
      "<line x1=\""
      <> int.to_string(v.0.x)
      <> "\" y1=\""
      <> int.to_string(v.0.y)
      <> "\" x2=\""
      <> int.to_string(v.1.x)
      <> "\" y2=\""
      <> int.to_string(v.1.y)
      <> "\" stroke-width=\"3\" stroke=\"red\" />"
    })
    |> string.join("\n")
    |> simplifile.append(file, _)
    |> result.map_error(fn(err) { echo err })
  let _ = simplifile.append(file, "</g></svg>")

  poses
  |> dict.values()
  |> list.map(fn(v) { v.x })
  |> list.sort(int.compare)
  |> fn(l) { #(list.first(l), list.last(l)) }
  |> echo
  poses
  |> dict.values()
  |> list.map(fn(v) { v.y })
  |> list.sort(int.compare)
  |> fn(l) { #(list.first(l), list.last(l)) }
  |> echo
  ""
}
