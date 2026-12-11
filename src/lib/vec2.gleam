import gleam/int
import gleam/list
import gleam/string

pub type Vec2 {
  Vec2(x: Int, y: Int)
}

pub fn new(x: Int, y: Int) {
  Vec2(x, y)
}

pub fn null() {
  Vec2(0, 0)
}

pub fn to_string(v: Vec2) -> String {
  [v.x, v.y] |> list.map(int.to_string) |> string.join(",")
}

pub fn add(a: Vec2, b: Vec2) -> Vec2 {
  Vec2(a.x + b.x, a.y + b.y)
}
