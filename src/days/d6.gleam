import gleam/dict.{type Dict}
import gleam/int
import gleam/io
import gleam/list
import gleam/option.{type Option, None, Some}
import gleam/pair.{map_first, map_second}
import gleam/result
import gleam/set.{type Set}
import gleam/string

type Light {
  Light(id: Int, neighbors: Set(Int))
}

fn add_neighbor(l: Light, n: Int) -> Light {
  Light(l.id, l.neighbors |> set.insert(n))
}

fn remove_neighbor(l: Light, n: Int) -> Light {
  Light(l.id, l.neighbors |> set.delete(n))
}

type State =
  Dict(Int, Light)

fn add_link(state: State, a: Int, b: Int) -> State {
  state
  |> dict.upsert(a, fn(x) {
    option.unwrap(x, Light(a, set.new())) |> add_neighbor(b)
  })
}

fn remove_link(state: State, a: Int, b: Int) -> State {
  state
  |> dict.get(a)
  |> result.map(remove_neighbor(_, b))
  |> result.map(dict.insert(state, a, _))
  |> result.unwrap(state)
}

fn parse_int(s: String) -> Int {
  s |> int.parse |> result.lazy_unwrap(fn() { panic })
}

fn parse_line(state: State, input: String) -> State {
  let #(main, others) =
    input
    |> string.split_once("-")
    |> result.lazy_unwrap(fn() { panic })
    |> pair.map_first(parse_int)
    |> pair.map_second(fn(y) { y |> string.split(",") |> list.map(parse_int) })

  let state =
    others |> list.fold(state, fn(acc, el) { add_link(acc, main, el) })
  let state =
    others |> list.fold(state, fn(acc, el) { add_link(acc, el, main) })
}

fn parse_input(input: String) -> State {
  input
  |> string.trim
  |> string.split("\n")
  |> list.fold(dict.new(), parse_line)
}

fn get_inner_square(state: State) -> State {
  let outer_members =
    state |> dict.filter(fn(_k, v) { set.size(v.neighbors) <= 3 })

  //remove them from dict
  let state = state |> dict.drop(outer_members |> dict.keys)

  //remove link from inner to outer
  outer_members
  |> dict.values()
  |> list.fold(state, fn(state, outer: Light) {
    outer.neighbors
    |> set.fold(state, fn(state, neighbor: Int) {
      remove_link(state, neighbor, outer.id)
    })
  })
}

fn print_state(state: State) -> State {
  state
  |> dict.each(fn(k, v) {
    let _ = io.print(int.to_string(k) <> ": ")
    v.neighbors
    |> set.to_list
    |> list.map(int.to_string)
    |> string.join(", ")
    |> io.print
    io.println("")
  })
  io.println("")
  state
}

fn get_innermost_square(state: State) -> State {
  case dict.size(state) {
    0 -> state
    1 -> state
    _ -> get_innermost_square(get_inner_square(state))
  }
}

pub fn part1(input: String) -> Int {
  input
  |> parse_input
  |> get_innermost_square
  |> dict.keys
  |> list.first
  |> result.unwrap(0)
}

pub fn part2(input: String) -> Int {
  todo
}
